import 'dart:async';

import 'package:school_platform/core/auth/oidc_client.dart';

/// Synthetic issuer of the fakes.
const String fakeIssuer = 'https://idp.example.invalid/realms/test';

/// In-memory [OidcClient]: no browser, no network. Tokens are generated
/// strings so tests can assert they never leak.
class FakeOidcClient implements OidcClient {
  FakeOidcClient({this.subject = 'subject-a', this.isWeb = false});

  String subject;
  final bool isWeb;

  int signInCalls = 0;
  int refreshCalls = 0;
  int revokeCalls = 0;
  int endSessionCalls = 0;
  int clearLocalCalls = 0;
  final List<bool> forceLoginRequests = <bool>[];
  final List<OidcLogoutHint> endSessionHints = <OidcLogoutHint>[];
  final List<String> revokedTokens = <String>[];

  /// Session restored at start-up (mobile), if any.
  bool storedSession = false;
  Object? restoreError;

  /// Result of the next [signIn]: null means cancelled (or navigating).
  bool cancelNextSignIn = false;
  Object? signInError;

  /// Refresh behaviour.
  Object? refreshError;
  Completer<void>? refreshGate;
  Duration expiresIn = const Duration(minutes: 5);

  Object? revokeError;

  /// Holds revocation calls until completed (e.g. the app is killed first).
  Completer<void>? revokeGate;

  /// Per-token revocation failure.
  bool Function(String refreshToken)? revokeFailsFor;
  Object? endSessionError;

  /// Pending web authorization requests: state -> whether the response will
  /// validate (nonce, iss, aud, signature).
  final Map<String, bool> pendingRequests = <String, bool>{};

  int _tokenCounter = 0;
  String? _accessToken;
  String? _refreshToken;
  String? _idToken;

  /// Emits like the library when a session is stored (see
  /// LibraryLikeOidcClient); the plain fake never does.
  final StreamController<void> storedController =
      StreamController<void>.broadcast();

  @override
  Stream<void> get sessionStored => storedController.stream;

  /// Emits like OidcLibraryClient when a refresh from an earlier session
  /// stored its result (see LibraryLikeOidcClient); the plain fake never does.
  final StreamController<void> staleController =
      StreamController<void>.broadcast();

  @override
  Stream<void> get staleSessionStored => staleController.stream;

  int waitForPendingRefreshCalls = 0;

  @override
  Future<bool> waitForPendingRefresh() async {
    waitForPendingRefreshCalls++;
    return true;
  }

  /// Every token value ever issued (for leak checks).
  final List<String> issuedSecrets = <String>[];

  String _issue(String kind) {
    final String value = 'fake-$kind-${++_tokenCounter}-${subject.hashCode}';
    issuedSecrets.add(value);
    return value;
  }

  OidcSession _newSession() {
    _accessToken = _issue('access');
    _refreshToken = _issue('refresh');
    _idToken = _issue('id');
    return OidcSession(
      issuer: fakeIssuer,
      subject: subject,
      accessToken: _accessToken!,
      expiresIn: expiresIn,
    );
  }

  @override
  String? get accessToken => _accessToken;

  @override
  Future<OidcSession?> restore() async {
    if (restoreError != null) {
      throw restoreError!;
    }
    return storedSession ? _newSession() : null;
  }

  @override
  Future<OidcSession?> completeRedirect(Uri callback) async {
    final String? state = callback.queryParameters['state'];
    if (pendingRequests.isEmpty) {
      return null;
    }
    final bool? valid = pendingRequests.remove(state);
    // Single use, and a rejected response also drops the pending request
    // (like OidcLibraryClient).
    pendingRequests.clear();
    if (valid == null) {
      throw const OidcCallbackRejected();
    }
    if (!valid) {
      throw const OidcCallbackRejected();
    }
    return _newSession();
  }

  @override
  Future<OidcSession?> signIn({required bool forceLogin}) async {
    signInCalls++;
    forceLoginRequests.add(forceLogin);
    if (signInError != null) {
      throw signInError!;
    }
    if (isWeb) {
      pendingRequests['state-$signInCalls'] = true;
      return null; // Navigating away.
    }
    if (cancelNextSignIn) {
      cancelNextSignIn = false;
      return null;
    }
    return _newSession();
  }

  @override
  Future<OidcSession> refresh() async {
    refreshCalls++;
    final Completer<void>? gate = refreshGate;
    if (gate != null) {
      await gate.future;
    }
    if (refreshError != null) {
      throw refreshError!;
    }
    if (_refreshToken == null) {
      throw const OidcRefreshRejected();
    }
    _accessToken = _issue('access');
    return OidcSession(
      issuer: fakeIssuer,
      subject: subject,
      accessToken: _accessToken!,
      expiresIn: expiresIn,
    );
  }

  @override
  Future<OidcLogoutHint?> clearLocal() async {
    clearLocalCalls++;
    final String? idToken = _idToken;
    final OidcLogoutHint? hint = idToken == null
        ? null
        : OidcLogoutHint(idToken: idToken, refreshToken: _refreshToken);
    _accessToken = null;
    _refreshToken = null;
    _idToken = null;
    return hint;
  }

  @override
  Future<void> revoke(String refreshToken) async {
    revokeCalls++;
    final Completer<void>? gate = revokeGate;
    if (gate != null) {
      await gate.future;
    }
    if (revokeError != null) {
      throw revokeError!;
    }
    if (revokeFailsFor?.call(refreshToken) ?? false) {
      throw const OidcNetworkFailure();
    }
    revokedTokens.add(refreshToken);
  }

  @override
  Future<void> endSession(OidcLogoutHint hint) async {
    endSessionCalls++;
    endSessionHints.add(hint);
    if (endSessionError != null) {
      throw endSessionError!;
    }
  }
}
