import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../storage/key_value_store.dart';
import 'auth_providers.dart';
import 'auth_state.dart';
import 'oidc_client.dart';
import 'token_store.dart';

/// What the HTTP layer needs from the session (implemented by
/// [AuthController]; faked in interceptor tests).
abstract interface class AuthSession {
  /// Incremented whenever the local session ends or a new one starts; a
  /// response stamped with an older value is dropped.
  int get generation;

  /// Cancelled on sign-out or expiry.
  CancelToken get cancelToken;

  /// A usable access token, refreshing first when it is due. Null when
  /// signed out (or the refresh was refused, which expires the session).
  Future<String?> validAccessToken();

  /// Called on a 401 for a request sent with [usedToken]: one shared
  /// refresh. Returns the token to retry with, or null when the session
  /// expired. Throws [OidcNetworkFailure] when the provider is unreachable
  /// (the session stays).
  Future<String?> refreshAfterUnauthorized(String? usedToken);

  /// A second 401 after the retry.
  Future<void> expire();

  /// An authenticated API response arrived (ends the "fresh sign-in" window).
  void markAuthenticatedResponse();
}

/// Keys in [appKeyValueStoreProvider].
abstract final class AuthStorageKeys {
  /// Next interactive sign-in sends `prompt=login` (after explicit sign-out).
  static const String forceLogin = 'auth.forceLogin';

  /// Web: a session was active in this tab (one-shot reload restore).
  static const String webActive = 'auth.webActive';

  /// Web: the one-shot reload restore was already used.
  static const String webRestoreTried = 'auth.webRestoreTried';

  /// Phones: refresh tokens still to be revoked at the provider (JSON list
  /// of refresh tokens only, nothing else). A token is queued before the
  /// revocation call and removed after it succeeded; the rest is retried on
  /// the next launch (ADR-023). Secure storage.
  static const String pendingRevoke = 'auth.pendingRevoke';

  /// Prefix of user-scoped values, wiped on sign-out and expiry.
  static const String userPrefix = 'user.';
}

/// Owns the session lifecycle (ADR-021): restore, sign-in, web redirect,
/// single-flight refresh timed on a monotonic clock, expiry and sign-out.
class AuthController extends Notifier<AuthState> implements AuthSession {
  int _epoch = 0;
  int _generation = 0;
  CancelToken _cancelToken = CancelToken();
  Duration? _deadline;
  Future<void>? _refreshInFlight;
  bool _freshSignIn = false;
  bool _started = false;

  /// Refresh this long before `expires_in` runs out.
  static const Duration refreshSkew = Duration(seconds: 30);

  OidcClient get _oidc => ref.read(oidcClientProvider);
  KeyValueStore get _flags => ref.read(appKeyValueStoreProvider);
  TokenStore get _tokens => ref.read(tokenStoreProvider);
  bool get _isWeb => ref.read(authEnvironmentProvider).isWeb;
  Duration _now() => ref.read(monotonicClockProvider)();

  @override
  AuthState build() {
    if (!_started) {
      _started = true;
      final StreamSubscription<void> stored = _oidc.sessionStored.listen(
        (_) => _onSessionStored(),
      );
      ref.onDispose(stored.cancel);
      final StreamSubscription<void> stale = _oidc.staleSessionStored.listen(
        (_) => unawaited(_discardLateSession()),
      );
      ref.onDispose(stale.cancel);
      scheduleMicrotask(_restore);
    }
    return const AuthRestoring();
  }

  @override
  int get generation => _generation;

  @override
  CancelToken get cancelToken => _cancelToken;

  SessionKey? get _key => switch (state) {
    SignedIn(:final SessionKey key) => key,
    _ => null,
  };

  Future<void> _restore() async {
    try {
      if (_isWeb) {
        final Uri? callback = ref.read(initialWebCallbackProvider);
        if (callback != null) {
          await handleWebRedirect(callback);
          return;
        }
        final bool wasActive =
            await _flags.read(AuthStorageKeys.webActive) == '1';
        final bool tried =
            await _flags.read(AuthStorageKeys.webRestoreTried) == '1';
        await _flags.delete(AuthStorageKeys.webActive);
        if (wasActive && !tried) {
          // One-shot reload restore: tokens lived only in memory.
          await _flags.write(AuthStorageKeys.webRestoreTried, '1');
          await _startInteractive(forceLogin: false);
          return;
        }
        state = const SignedOut(SignedOutReason.none);
        return;
      }
      // A refresh token that could not be revoked at the last sign-out.
      unawaited(retryPendingRevocations());
      final OidcSession? session = await _oidc.restore();
      if (session == null) {
        state = const SignedOut(SignedOutReason.none);
        return;
      }
      // Remaining lifetime is unknown without the wall clock: refresh on
      // first use.
      await _startSession(session, fresh: false, refreshNow: true);
    } on Object {
      state = const SignedOut(SignedOutReason.failed);
    }
  }

  /// Completes a web top-level redirect ([callback] was already removed
  /// from the address bar).
  Future<void> handleWebRedirect(Uri callback) async {
    state = const Authenticating();
    try {
      final OidcSession? session = await _oidc.completeRedirect(callback);
      if (session == null) {
        state = const SignedOut(SignedOutReason.none);
        return;
      }
      await _startSession(session, fresh: true);
    } on Object {
      state = const SignedOut(SignedOutReason.failed);
    }
  }

  /// The library stored a session. While signed out that can only be a
  /// refresh that outlived its session (also one this controller already
  /// gave up on after a timeout): forget, clear, queue and revoke it
  /// (V6-04). Expected stores (restore, sign-in, refresh) happen while
  /// restoring, authenticating or signed in and are left alone; a stale
  /// store in those states arrives on `staleSessionStored` (V6-06).
  void _onSessionStored() {
    if (state is SignedOut) {
      unawaited(_discardLateSession(onlyWhileSignedOut: true));
    }
  }

  /// User-initiated sign-in. Never called automatically after an expiry.
  Future<void> signIn() async {
    if (state is Authenticating || state is SignedIn) {
      return;
    }
    // A refresh abandoned at sign-out must land (and be discarded) while
    // still signed out, never in the middle of the new sign-in. If it is
    // still running after the limit, do not sign in now (V6-06): its late
    // result would replace the new session. No new refresh can start while
    // signed out, so once it has finished, sign-in is safe.
    bool idle;
    try {
      idle = await _oidc.waitForPendingRefresh();
    } on Object {
      idle = false;
    }
    await Future<void>.delayed(Duration.zero);
    await _discardTail;
    if (state is Authenticating || state is SignedIn) {
      return;
    }
    if (!idle) {
      state = const SignedOut(SignedOutReason.failed);
      return;
    }
    final bool forceLogin =
        await _flags.read(AuthStorageKeys.forceLogin) == '1';
    await _startInteractive(forceLogin: forceLogin);
  }

  Future<void> _startInteractive({required bool forceLogin}) async {
    final AuthState previous = state;
    state = const Authenticating();
    try {
      final OidcSession? session = await _oidc.signIn(forceLogin: forceLogin);
      if (session == null) {
        if (_isWeb) {
          return; // The page is navigating to the provider.
        }
        state = previous is SignedOut
            ? previous
            : const SignedOut(SignedOutReason.none);
        return;
      }
      await _startSession(session, fresh: true);
    } on Object {
      state = const SignedOut(SignedOutReason.failed);
    }
  }

  Future<void> _startSession(
    OidcSession session, {
    required bool fresh,
    bool refreshNow = false,
  }) async {
    _epoch++;
    _generation++;
    _cancelToken = CancelToken();
    _refreshInFlight = null;
    _freshSignIn = fresh;
    _deadline = refreshNow ? Duration.zero : _deadlineFor(session.expiresIn);
    await _flags.delete(AuthStorageKeys.forceLogin);
    if (_isWeb) {
      await _flags.write(AuthStorageKeys.webActive, '1');
      await _flags.delete(AuthStorageKeys.webRestoreTried);
    }
    state = SignedIn(
      SessionKey(
        issuer: session.issuer,
        subject: session.subject,
        epoch: _epoch,
      ),
      accessExpiry: _deadline,
    );
  }

  Duration? _deadlineFor(Duration? expiresIn) {
    if (expiresIn == null) {
      return null;
    }
    final Duration usable = expiresIn > refreshSkew * 2
        ? expiresIn - refreshSkew
        : expiresIn ~/ 2;
    return _now() + usable;
  }

  bool get _refreshDue {
    final Duration? deadline = _deadline;
    return deadline != null && _now() >= deadline;
  }

  @override
  Future<String?> validAccessToken() async {
    if (state is! SignedIn) {
      return null;
    }
    if (_refreshDue) {
      try {
        await _refreshOnce();
      } on OidcNetworkFailure {
        // Keep the session; the request may still succeed or get a 401.
      } on OidcRefreshRejected {
        return null;
      }
    }
    return state is SignedIn ? _oidc.accessToken : null;
  }

  @override
  Future<String?> refreshAfterUnauthorized(String? usedToken) async {
    if (state is! SignedIn) {
      return null;
    }
    final String? current = _oidc.accessToken;
    if (usedToken != null && current != null && current != usedToken) {
      return current; // Another request already refreshed.
    }
    try {
      await _refreshOnce();
    } on OidcRefreshRejected {
      return null;
    }
    return state is SignedIn ? _oidc.accessToken : null;
  }

  /// Single-flight refresh. Rethrows [OidcNetworkFailure]; a refusal
  /// expires the session and throws [OidcRefreshRejected].
  Future<void> _refreshOnce() => _refreshInFlight ??= _refresh().whenComplete(
    () => _refreshInFlight = null,
  );

  Future<void> _refresh() async {
    final int generation = _generation;
    final SessionKey? key = _key;
    final OidcSession session;
    try {
      session = await _oidc.refresh();
    } on OidcNetworkFailure {
      rethrow;
    } on Object {
      if (generation == _generation) {
        // Refused (invalid_grant, incl. the 30-day limit): nothing to revoke.
        await _expire(revoke: false);
      }
      throw const OidcRefreshRejected();
    }
    if (generation != _generation) {
      // The session ended while the refresh was in flight. The library has
      // already stored the new tokens again (S6-01): remove and revoke them.
      await _discardLateSession();
      throw const OidcRefreshRejected();
    }
    if (key == null ||
        session.subject != key.subject ||
        session.issuer != key.issuer) {
      await _expire(revoke: true);
      throw const OidcRefreshRejected();
    }
    _deadline = _deadlineFor(session.expiresIn);
  }

  @override
  void markAuthenticatedResponse() => _freshSignIn = false;

  /// Ends the session without contacting the provider: refresh refused, or
  /// a 401 after the retry. A 401 straight after a fresh sign-in shows the
  /// error banner instead of "expired" and nothing signs in again.
  ///
  /// Called by the HTTP layer on a 401 after the retry: on a phone the
  /// refresh token still works at the provider, so it is revoked (queued
  /// first) like at sign-out (S6-03).
  @override
  Future<void> expire() => _expire(revoke: true);

  Future<void> _expire({required bool revoke}) async {
    if (state is! SignedIn) {
      return;
    }
    final bool phoneRevoke = revoke && !_isWeb;
    final OidcLogoutHint? hint = await _clearLocal(
      _freshSignIn ? SignedOutReason.failed : SignedOutReason.expired,
      queueRevocation: phoneRevoke,
    );
    final String? refreshToken = hint?.refreshToken;
    if (phoneRevoke && refreshToken != null) {
      unawaited(_revokeQueued(refreshToken));
    }
  }

  /// A refresh finished after the session ended: forget what the library
  /// stored meanwhile and revoke that refresh token. If a new session has
  /// started in between, the library's state can no longer be trusted, so
  /// that session ends as well.
  Future<void> _discardTail = Future<void>.value();

  /// Serialised: the refresh path and the stored-session event may both
  /// report the same late session.
  Future<void> _discardLateSession({bool onlyWhileSignedOut = false}) {
    final Future<void> run = _discardTail.then((_) {
      if (onlyWhileSignedOut && state is! SignedOut) {
        return null;
      }
      return _discardLateSessionNow();
    });
    _discardTail = run.then<void>((_) {}, onError: (Object _) {});
    return run;
  }

  Future<void> _discardLateSessionNow() async {
    OidcLogoutHint? hint;
    if (state is SignedIn) {
      hint = await _clearLocal(
        SignedOutReason.failed,
        queueRevocation: !_isWeb,
      );
    } else {
      try {
        hint = await _oidc.clearLocal();
      } on Object {
        hint = null;
      }
      final String? queued = hint?.refreshToken;
      if (!_isWeb && queued != null) {
        await _enqueueRevocation(queued);
      }
      try {
        await _tokens.clearAll();
      } on Object {
        // Not fatal.
      }
    }
    final String? refreshToken = hint?.refreshToken;
    if (refreshToken == null) {
      return;
    }
    if (_isWeb) {
      try {
        await _oidc.revoke(refreshToken);
      } on Object {
        // Best effort on web.
      }
      return;
    }
    await _revokeQueued(refreshToken);
  }

  /// Signs out: clears everything locally first (works offline), then
  /// revokes the refresh token and runs RP-initiated logout. On a phone the
  /// refresh token is queued in secure storage before the revocation call
  /// and removed only after it succeeded, so a failure or a killed app
  /// leaves it for the next launch (ADR-023); on web it stays best effort.
  Future<void> signOut() async {
    final OidcLogoutHint? hint = await _clearLocal(
      SignedOutReason.signedOut,
      queueRevocation: !_isWeb,
    );
    await _flags.write(AuthStorageKeys.forceLogin, '1');
    if (hint == null) {
      return;
    }
    final String? refreshToken = hint.refreshToken;
    if (refreshToken != null) {
      if (_isWeb) {
        try {
          await _oidc.revoke(refreshToken);
        } on Object {
          // Best effort on web.
        }
      } else {
        await _revokeQueued(refreshToken);
      }
    }
    try {
      await _oidc.endSession(hint);
    } on Object {
      // Best effort: the local session is already gone.
    }
  }

  static const int _maxQueuedRevocations = 5;

  /// Every read-modify-write of the queue runs through this chain, so a
  /// retry at start-up and a sign-out cannot lose each other's updates.
  Future<void> _queueTail = Future<void>.value();

  Future<T> _serialised<T>(Future<T> Function() action) {
    final Future<T> result = _queueTail.then((_) => action());
    _queueTail = result.then<void>((_) {}, onError: (Object _) {});
    return result;
  }

  Future<List<String>> _readQueue() async {
    try {
      final String? raw = await _flags.read(AuthStorageKeys.pendingRevoke);
      if (raw == null) {
        return <String>[];
      }
      return (jsonDecode(raw) as List<dynamic>).whereType<String>().toList();
    } on Object {
      return <String>[];
    }
  }

  Future<void> _writeQueue(List<String> tokens) async {
    try {
      if (tokens.isEmpty) {
        await _flags.delete(AuthStorageKeys.pendingRevoke);
      } else {
        await _flags.write(AuthStorageKeys.pendingRevoke, jsonEncode(tokens));
      }
    } on Object {
      // Nothing more can be done; the token expires after 30 days anyway.
    }
  }

  Future<void> _enqueueRevocation(String refreshToken) => _serialised(() async {
    final List<String> queued = await _readQueue();
    if (queued.contains(refreshToken)) {
      return;
    }
    queued.add(refreshToken);
    await _writeQueue(
      queued.length > _maxQueuedRevocations
          ? queued.sublist(queued.length - _maxQueuedRevocations)
          : queued,
    );
  });

  Future<void> _dequeueRevocation(String refreshToken) => _serialised(() async {
    final List<String> queued = await _readQueue();
    if (queued.remove(refreshToken)) {
      await _writeQueue(queued);
    }
  });

  /// Revokes a queued token; removes it from the queue only on success.
  Future<void> _revokeQueued(String refreshToken) async {
    try {
      await _oidc.revoke(refreshToken);
    } on Object {
      return; // Stays queued for the next launch.
    }
    await _dequeueRevocation(refreshToken);
  }

  /// Retries queued revocations; each record is deleted after success.
  Future<void> retryPendingRevocations() async {
    final List<String> queued = await _serialised(_readQueue);
    for (final String token in queued) {
      await _revokeQueued(token);
    }
  }

  /// With [queueRevocation] (phones) the refresh token is queued for
  /// revocation before the stored tokens are deleted.
  Future<OidcLogoutHint?> _clearLocal(
    SignedOutReason reason, {
    bool queueRevocation = false,
  }) async {
    _generation++;
    _cancelToken.cancel('session ended');
    _cancelToken = CancelToken();
    _deadline = null;
    _refreshInFlight = null;
    _freshSignIn = false;
    // State first: the session key disappears, which resets /me, the school
    // selection and the active role (S-03) and sends the router to sign-in.
    state = SignedOut(reason);
    try {
      ref.read(clearImageCacheProvider)();
    } on Object {
      // Not fatal.
    }
    OidcLogoutHint? hint;
    try {
      hint = await _oidc.clearLocal();
    } on Object {
      hint = null;
    }
    final String? refreshToken = hint?.refreshToken;
    if (queueRevocation && refreshToken != null) {
      await _enqueueRevocation(refreshToken);
    }
    try {
      await _tokens.clearAll();
    } on Object {
      // Storage failure must not keep the user signed in.
    }
    final KeyValueStore flags = _flags;
    try {
      await flags.delete(AuthStorageKeys.webActive);
      await flags.delete(AuthStorageKeys.webRestoreTried);
      for (final String key in await flags.keys()) {
        if (key.startsWith(AuthStorageKeys.userPrefix)) {
          await flags.delete(key);
        }
      }
    } on Object {
      // Not fatal.
    }
    return hint;
  }
}

final NotifierProvider<AuthController, AuthState> authControllerProvider =
    NotifierProvider<AuthController, AuthState>(AuthController.new);

/// The current [SessionKey], or null when not signed in.
final Provider<SessionKey?> sessionKeyProvider = Provider<SessionKey?>((
  Ref ref,
) {
  final AuthState state = ref.watch(authControllerProvider);
  return state is SignedIn ? state.key : null;
});
