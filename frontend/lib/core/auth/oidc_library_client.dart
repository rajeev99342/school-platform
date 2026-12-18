import 'dart:async';

import 'package:http/http.dart' as http;
import 'package:oidc/oidc.dart';

import 'auth_config.dart';
import 'oidc_client.dart';
import 'token_store.dart';

/// [OidcClient] backed by package `oidc` (Bdaya-Dev): Custom Tabs / Auth
/// Tab on Android, an ephemeral `ASWebAuthenticationSession` on iOS, and a
/// same-page top-level redirect on web (ADR-021).
///
/// The library builds the request (PKCE S256, `state`, `nonce`), exchanges
/// the code and validates the ID token (signature, `iss`, `aud`, `nonce`,
/// `exp`/`iat`). Its automatic refresh, userinfo call and session
/// monitoring are off: `AuthController` decides when to refresh.
class OidcLibraryClient implements OidcClient {
  OidcLibraryClient({
    required this._config,
    required this._store,
    required this._isWeb,
    this._httpClient,
    this._networkTimeout = defaultNetworkTimeout,
  });

  /// Upper bound for one provider call (discovery, token, refresh,
  /// revocation, logout). A timeout counts as "provider unreachable"
  /// ([OidcNetworkFailure]): the session stays and nothing hangs (S6-06).
  static const Duration defaultNetworkTimeout = Duration(seconds: 20);

  final AuthConfig _config;
  final TokenStore _store;
  final bool _isWeb;
  final http.Client? _httpClient;
  final Duration _networkTimeout;
  OidcUserManager? _manager;

  Future<T> _bounded<T>(Future<T> call) => call.timeout(_networkTimeout);

  final StreamController<void> _stored = StreamController<void>.broadcast();
  final StreamController<void> _staleStored =
      StreamController<void>.broadcast();

  /// Incremented by [clearLocal] and [signIn]: a library refresh that
  /// finishes under a different value belongs to an earlier session.
  int _sessionEpoch = 0;
  StreamSubscription<OidcUser?>? _userChanges;

  /// The library's own refresh call. It outlives a timed-out [refresh]
  /// (Future.timeout does not cancel it); only one runs at a time.
  Future<OidcUser?>? _libraryRefresh;

  @override
  Stream<void> get sessionStored => _stored.stream;

  @override
  Stream<void> get staleSessionStored => _staleStored.stream;

  @override
  Future<bool> waitForPendingRefresh() async {
    final Future<OidcUser?>? running = _libraryRefresh;
    if (running == null) {
      return true;
    }
    try {
      await _bounded(running);
    } on Object {
      // Failed, or still hanging after the limit (checked below).
    }
    return _libraryRefresh == null;
  }

  /// Requested scopes. Phones add `offline_access` (sign-in lasts up to 30
  /// days, ADR-023); the web build never requests it (ADR-021). The API
  /// audience is a default client scope of the realm, so it is not listed.
  static List<String> scopesFor({required bool isWeb}) => isWeb
      ? const <String>['openid']
      : const <String>['openid', 'offline_access'];

  static const OidcPlatformSpecificOptions platformOptions =
      OidcPlatformSpecificOptions(
        web: OidcPlatformSpecificOptions_Web(
          navigationMode:
              OidcPlatformSpecificOptions_Web_NavigationMode.samePage,
        ),
        ios: OidcNativeOptionsApple(prefersEphemeralWebBrowserSession: true),
        macos: OidcNativeOptionsApple(prefersEphemeralWebBrowserSession: true),
      );

  OidcUserManager _create() => OidcUserManager.lazy(
    discoveryDocumentUri: OidcUtils.getOpenIdConfigWellKnownUri(_config.issuer),
    clientCredentials: OidcClientAuthentication.none(
      clientId: _config.clientId,
    ),
    store: _store,
    httpClient: _httpClient,
    settings: OidcUserManagerSettings(
      redirectUri: _config.redirectUri,
      postLogoutRedirectUri: _config.postLogoutRedirectUri,
      scope: scopesFor(isWeb: _isWeb),
      expectedIssuer: _config.issuer,
      initMode: OidcInitMode.blockingValidate,
      // Refresh timing is owned by AuthController (monotonic clock).
      refreshBefore: (_) => null,
      // A stored session is accepted as-is at start-up; AuthController
      // refreshes it at once, which validates the new ID token.
      isLoadedTokenAcceptable: (_, _) => true,
      userInfoSettings: const OidcUserInfoSettings(sendUserInfoRequest: false),
      revokeTokensOnLogout: false,
      options: platformOptions,
    ),
  );

  Future<OidcUserManager> _ready() async {
    final OidcUserManager manager = _manager ??= _watch(_create());
    try {
      await _bounded(manager.init());
      return manager;
    } on Object catch (error) {
      await _discard();
      throw _classify(error);
    }
  }

  OidcUserManager _watch(OidcUserManager manager) {
    unawaited(_userChanges?.cancel());
    // skip(1): the stream replays the current value on listen.
    _userChanges = manager.userChanges().skip(1).listen((OidcUser? user) {
      if (user != null) {
        _stored.add(null);
      }
    });
    return manager;
  }

  Future<void> _discard() async {
    final OidcUserManager? manager = _manager;
    _manager = null;
    unawaited(_userChanges?.cancel());
    _userChanges = null;
    if (manager != null) {
      try {
        await manager.dispose();
      } on Object {
        // Ignore: the manager is gone either way.
      }
    }
  }

  static bool _isNetwork(Object error) =>
      error is http.ClientException ||
      error is TimeoutException ||
      (error is OidcException &&
          error.errorResponse == null &&
          error.internalException != null &&
          _isNetwork(error.internalException!));

  static Exception _classify(Object error) =>
      _isNetwork(error) ? const OidcNetworkFailure() : const OidcSignInFailed();

  static OidcSession _session(OidcUser user) {
    final String? accessToken = user.token.accessToken;
    final String? subject = user.uid;
    final Uri? issuer = user.claims.issuer;
    if (accessToken == null || subject == null || issuer == null) {
      throw const OidcCallbackRejected();
    }
    return OidcSession(
      issuer: issuer.toString(),
      subject: subject,
      accessToken: accessToken,
      expiresIn: user.token.expiresIn,
    );
  }

  @override
  Future<OidcSession?> restore() async {
    final OidcUser? user = (await _ready()).currentUser;
    return user == null ? null : _session(user);
  }

  @override
  Future<OidcSession?> completeRedirect(Uri callback) async {
    final String? state = callback.queryParameters['state'];
    final Set<String> pending = await _store.getAllKeys(
      OidcStoreNamespace.state,
    );
    if (pending.isEmpty) {
      return null; // No sign-in in progress: ignore the response.
    }
    if (state == null || !pending.contains(state)) {
      // Not ours: a sign-in that is answered by a forged or stale response
      // cannot be completed safely, so the pending request goes too.
      await _store.clearPendingRequests();
      throw const OidcCallbackRejected();
    }
    bool completed = false;
    try {
      await _store.setStateResponseData(
        state: state,
        stateData: callback.toString(),
      );
      // The library processes stored responses during init().
      await _discard();
      final OidcUser? user = (await _ready()).currentUser;
      if (user == null) {
        throw const OidcCallbackRejected();
      }
      final OidcSession session = _session(user);
      completed = true;
      return session;
    } on OidcNetworkFailure {
      rethrow;
    } on Object {
      throw const OidcCallbackRejected();
    } finally {
      // Single use: never leave state, response or verifier behind.
      await _store.setStateResponseData(state: state, stateData: null);
      await _store.setStateData(state: state, stateData: null);
      await _store.setStateCodeVerifier(state: state, codeVerifier: null);
      if (!completed) {
        await _store.clearPendingRequests();
      }
    }
  }

  /// Authorization request overrides: `prompt=login` after an explicit
  /// sign-out; never a `login_hint` or `id_token_hint`.
  static ({List<String>? prompt, String? loginHint}) loginOverrides({
    required bool forceLogin,
  }) => (prompt: forceLogin ? const <String>['login'] : null, loginHint: null);

  @override
  Future<OidcSession?> signIn({required bool forceLogin}) async {
    final OidcUserManager manager = await _ready();
    final ({List<String>? prompt, String? loginHint}) overrides =
        loginOverrides(forceLogin: forceLogin);
    _sessionEpoch++;
    try {
      final OidcUser? user = await manager.loginAuthorizationCodeFlow(
        promptOverride: overrides.prompt,
        loginHint: overrides.loginHint,
        includeIdTokenHintFromCurrentUser: false,
      );
      return user == null ? null : _session(user);
    } on Object catch (error) {
      throw _classify(error);
    }
  }

  @override
  Future<OidcSession> refresh() async {
    final OidcUserManager? manager = _manager;
    if (manager == null || manager.currentUser == null) {
      throw const OidcRefreshRejected();
    }
    final OidcUser? user;
    try {
      // Join a running library refresh instead of starting a second one.
      final Future<OidcUser?> running = _libraryRefresh ??= _trackedRefresh(
        manager,
      );
      user = await _bounded(running);
    } on Object catch (error) {
      throw _isNetwork(error)
          ? const OidcNetworkFailure()
          : const OidcRefreshRejected();
    }
    if (user == null) {
      throw const OidcRefreshRejected();
    }
    return _session(user);
  }

  /// The library saves a refresh result even after [clearLocal] or a new
  /// [signIn]; report such a result as stale (V6-06).
  Future<OidcUser?> _trackedRefresh(OidcUserManager manager) {
    final int epoch = _sessionEpoch;
    return manager
        .refreshToken()
        .then((OidcUser? user) {
          if (user != null && epoch != _sessionEpoch) {
            _staleStored.add(null);
          }
          return user;
        })
        .whenComplete(() => _libraryRefresh = null);
  }

  @override
  String? get accessToken => _manager?.currentUser?.token.accessToken;

  @override
  Future<OidcLogoutHint?> clearLocal() async {
    _sessionEpoch++;
    final OidcUser? user = _manager?.currentUser;
    final OidcLogoutHint? hint = user == null
        ? null
        : OidcLogoutHint(
            idToken: user.idToken,
            refreshToken: user.token.refreshToken,
          );
    try {
      await _manager?.forgetUser();
    } on Object {
      // Storage is cleared by the caller as well.
    }
    return hint;
  }

  @override
  Future<void> revoke(String refreshToken) async {
    try {
      final OidcUserManager manager = _manager ?? await _ready();
      final OidcProviderMetadata metadata = manager.discoveryDocument;
      final Uri? revocation = metadata.revocationEndpoint;
      if (revocation != null) {
        await _bounded(
          OidcEndpoints.revokeToken(
            revocationEndpoint: revocation,
            request: OidcRevocationRequest(
              token: refreshToken,
              tokenTypeHint:
                  OidcConstants_RevocationParameters_TokenType.refreshToken,
              clientId: _config.clientId,
            ),
            credentials: OidcClientAuthentication.none(
              clientId: _config.clientId,
            ),
            client: _httpClient,
          ),
        );
        return;
      }
      final Uri? logout = metadata.endSessionEndpoint;
      if (logout == null) {
        throw const OidcSignInFailed();
      }
      // Keycloak back-channel logout of the (offline) session.
      final http.Response response = await _bounded(
        (_httpClient ?? http.Client()).post(
          logout,
          body: <String, String>{
            'client_id': _config.clientId,
            'refresh_token': refreshToken,
          },
        ),
      );
      if (response.statusCode >= 300) {
        throw const OidcSignInFailed();
      }
    } on OidcNetworkFailure {
      rethrow;
    } on Object catch (error) {
      throw _classify(error);
    }
  }

  /// The RP-initiated logout request (OIDC RP-Initiated Logout 1.0).
  static OidcEndSessionRequest endSessionRequest(
    AuthConfig config,
    OidcLogoutHint hint,
  ) => OidcEndSessionRequest(
    idTokenHint: hint.idToken,
    clientId: config.clientId,
    postLogoutRedirectUri: config.postLogoutRedirectUri,
  );

  @override
  Future<void> endSession(OidcLogoutHint hint) async {
    final OidcUserManager manager = _manager ?? await _ready();
    final OidcProviderMetadata metadata = manager.discoveryDocument;
    if (metadata.endSessionEndpoint == null) {
      return;
    }
    await OidcFlutter.getPlatformEndSessionResponse(
      metadata: metadata,
      request: endSessionRequest(_config, hint),
      options: platformOptions,
      preparationResult: OidcFlutter.prepareForRedirectFlow(platformOptions),
    );
  }
}
