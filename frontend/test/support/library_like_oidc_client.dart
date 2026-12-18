import 'dart:async';

import 'package:oidc_core/oidc_core.dart';
import 'package:school_platform/core/auth/oidc_client.dart';
import 'package:school_platform/core/auth/token_store.dart';

import 'fake_oidc_client.dart';

/// Behaves like package oidc_core 4.0.0 where it matters for S6-01: the
/// session lives in the [TokenStore] (secure storage on phones), and a
/// refresh saves the new tokens when its response arrives, even if
/// `forgetUser()` ran in the meantime (user_manager_base.dart `_refreshToken`
/// calls saveUser()/userSubject.add() unconditionally).
class LibraryLikeOidcClient extends FakeOidcClient {
  LibraryLikeOidcClient(this._store);

  final TokenStore _store;
  static const String _userKey = 'user';
  int _n = 0;

  /// Like OidcLibraryClient's session epoch: bumped by clearLocal and signIn.
  int _epoch = 0;
  String? _access;
  String? _refresh;

  /// Every refresh token this "library" issued.
  final List<String> issuedRefreshTokens = <String>[];

  OidcSession _session() => OidcSession(
    issuer: fakeIssuer,
    subject: subject,
    accessToken: _access!,
    expiresIn: expiresIn,
  );

  Future<void> _issueAndSave() async {
    _n++;
    _access = 'lib-access-$_n';
    _refresh = 'lib-refresh-$_n';
    issuedRefreshTokens.add(_refresh!);
    issuedSecrets
      ..add(_access!)
      ..add(_refresh!);
    await _store.setMany(
      OidcStoreNamespace.secureTokens,
      values: <String, String>{_userKey: '$_access|$_refresh'},
    );
    storedController.add(null); // userSubject.add(newUser)
  }

  @override
  String? get accessToken => _access;

  @override
  Future<OidcSession?> restore() async {
    final Map<String, String> saved = await _store.getMany(
      OidcStoreNamespace.secureTokens,
      keys: <String>{_userKey},
    );
    final String? value = saved[_userKey];
    if (value == null) {
      return null;
    }
    final List<String> parts = value.split('|');
    _access = parts[0];
    _refresh = parts[1];
    return _session();
  }

  @override
  Future<OidcSession?> signIn({required bool forceLogin}) async {
    signInCalls++;
    forceLoginRequests.add(forceLogin);
    _epoch++;
    await _issueAndSave();
    return _session();
  }

  /// When set, [refresh] gives up with [OidcNetworkFailure] once this
  /// completes (like OidcLibraryClient's timeout) while the library call
  /// keeps running and saves its result later.
  Completer<void>? timeoutFires;

  Future<void>? _running;

  /// Completes when the underlying (possibly abandoned) refresh finished.
  Future<void> get libraryRefreshDone => _running ?? Future<void>.value();

  /// When set, [waitForPendingRefresh] stops waiting once this completes,
  /// like OidcLibraryClient's time limit.
  Completer<void>? waitLimitFires;

  /// Test hook: report "no refresh running" even when one is (to exercise
  /// the stale-store defence behind the sign-in check).
  bool reportIdle = false;

  @override
  Future<bool> waitForPendingRefresh() async {
    waitForPendingRefreshCalls++;
    final Completer<void>? limit = waitLimitFires;
    await (limit == null
        ? libraryRefreshDone
        : Future.any(<Future<void>>[libraryRefreshDone, limit.future]));
    return reportIdle || _running == null;
  }

  @override
  Future<OidcSession> refresh() {
    final Future<OidcSession> inner = _libraryRefresh();
    final Future<void> running = inner.then((_) {}, onError: (Object _) {});
    _running = running;
    running.whenComplete(() {
      if (identical(_running, running)) {
        _running = null;
      }
    });
    final Completer<void>? fire = timeoutFires;
    if (fire == null) {
      return inner;
    }
    return Future.any(<Future<OidcSession>>[
      inner,
      fire.future.then<OidcSession>((_) => throw const OidcNetworkFailure()),
    ]);
  }

  Future<OidcSession> _libraryRefresh() async {
    refreshCalls++;
    if (_refresh == null) {
      throw const OidcRefreshRejected();
    }
    final int epoch = _epoch;
    final Completer<void>? gate = refreshGate;
    if (gate != null) {
      await gate.future;
    }
    await _issueAndSave(); // Regardless of forgetUser() meanwhile.
    if (epoch != _epoch) {
      staleController.add(null);
    }
    return _session();
  }

  @override
  Future<OidcLogoutHint?> clearLocal() async {
    clearLocalCalls++;
    _epoch++;
    final OidcLogoutHint? hint = _refresh == null
        ? null
        : OidcLogoutHint(idToken: 'lib-id', refreshToken: _refresh);
    _access = null;
    _refresh = null;
    await _store.removeMany(
      OidcStoreNamespace.secureTokens,
      keys: <String>{_userKey},
    );
    return hint;
  }
}
