import 'package:flutter/foundation.dart';

/// A signed-in OIDC session as the app sees it. The access token is opaque
/// (roles come only from `/me`). [toString] never prints the token.
@immutable
class OidcSession {
  const OidcSession({
    required this.issuer,
    required this.subject,
    required this.accessToken,
    this.expiresIn,
  });

  /// `iss` and `sub` of the validated ID token.
  final String issuer;
  final String subject;
  final String accessToken;

  /// `expires_in` of the token response (relative, never a wall-clock time).
  final Duration? expiresIn;

  @override
  String toString() => 'OidcSession(<redacted>)';
}

/// What RP-initiated logout and revocation need, captured before the local
/// session is cleared. Held in memory for one sign-out only.
@immutable
class OidcLogoutHint {
  const OidcLogoutHint({required this.idToken, this.refreshToken});

  final String idToken;
  final String? refreshToken;

  @override
  String toString() => 'OidcLogoutHint(<redacted>)';
}

/// The identity provider refused the refresh (`invalid_grant` and other
/// OAuth errors, or an invalid refreshed ID token). The session is over.
class OidcRefreshRejected implements Exception {
  const OidcRefreshRejected();

  @override
  String toString() => 'OidcRefreshRejected';
}

/// The identity provider could not be reached. Never a reason to sign out.
class OidcNetworkFailure implements Exception {
  const OidcNetworkFailure();

  @override
  String toString() => 'OidcNetworkFailure';
}

/// An authorization response that does not belong to a pending request of
/// this app, or that failed validation (state, nonce, issuer, audience,
/// signature).
class OidcCallbackRejected implements Exception {
  const OidcCallbackRejected();

  @override
  String toString() => 'OidcCallbackRejected';
}

/// Interactive sign-in failed for another reason (error response).
class OidcSignInFailed implements Exception {
  const OidcSignInFailed();

  @override
  String toString() => 'OidcSignInFailed';
}

/// App-owned port over the OIDC library (ADR-021). Production uses
/// `OidcLibraryClient` (package `oidc`); tests use a fake.
///
/// Authorization Code + PKCE S256 with `state` and `nonce`, system browser
/// only, no client secret. The ID token is validated by the library.
abstract interface class OidcClient {
  /// Restores a stored session (mobile), or null. Throws
  /// [OidcNetworkFailure] when the provider cannot be reached.
  Future<OidcSession?> restore();

  /// Completes a web top-level redirect. Returns null when there is no
  /// pending request (the response is ignored); throws
  /// [OidcCallbackRejected] for a state that matches no pending request or
  /// an invalid response. The pending request is deleted either way.
  Future<OidcSession?> completeRedirect(Uri callback);

  /// Starts interactive sign-in in the system browser. With [forceLogin]
  /// the request carries `prompt=login`; no `login_hint` is ever sent.
  /// Returns null when the user cancelled or, on web, when the page is
  /// navigating to the provider.
  Future<OidcSession?> signIn({required bool forceLogin});

  /// Standard `refresh_token` grant. Throws [OidcRefreshRejected] or
  /// [OidcNetworkFailure].
  Future<OidcSession> refresh();

  /// The current access token, or null.
  String? get accessToken;

  /// Forgets the local session (memory and storage) and returns what
  /// [revoke] and [endSession] need. Never touches the network.
  Future<OidcLogoutHint?> clearLocal();

  /// Revokes [refreshToken] at the provider: RFC 7009 revocation when
  /// discovery advertises it, otherwise the provider's logout endpoint with
  /// the refresh token (Keycloak). Throws when the provider cannot be
  /// reached or refuses (ADR-023: phones queue a retry).
  Future<void> revoke(String refreshToken);

  /// RP-initiated logout with `id_token_hint`, `client_id` and the exact
  /// `post_logout_redirect_uri`.
  Future<void> endSession(OidcLogoutHint hint);

  /// Emits whenever the library has stored a session: sign-in, restore and
  /// every refresh, including a refresh the caller already gave up on (a
  /// timeout does not cancel the library call, which saves its result when
  /// it finally arrives). [AuthController] removes and revokes any session
  /// stored while it is signed out (V6-04).
  Stream<void> get sessionStored;

  /// Emits when a refresh that started under an earlier session (before a
  /// [clearLocal] or [signIn]) has stored its result: whatever is stored now
  /// is not the current session. [AuthController] discards and revokes it in
  /// every state, also while signed in (V6-06).
  Stream<void> get staleSessionStored;

  /// Waits (bounded) until no library refresh is running, so a late result
  /// cannot be stored while a new sign-in is in progress. Returns false when
  /// a refresh is still running after the limit: the caller must not start
  /// a sign-in then (V6-06).
  Future<bool> waitForPendingRefresh();
}
