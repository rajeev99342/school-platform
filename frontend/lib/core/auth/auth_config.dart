import 'package:flutter/foundation.dart';

import '../config/app_config.dart';

/// Thrown when an OIDC `--dart-define` is missing for this build.
class MissingAuthConfigException implements Exception {
  const MissingAuthConfigException(this.defineName);

  final String defineName;

  @override
  String toString() =>
      'MissingAuthConfigException: $defineName is not configured. Pass '
      '--dart-define=$defineName=... to the build or run command. Local '
      'defaults are only used for debug web builds.';
}

/// OIDC settings of the app (ADR-014, ADR-021). They come only from
/// `--dart-define` values; there is no client secret.
@immutable
class AuthConfig {
  const AuthConfig({
    required this.issuer,
    required this.clientId,
    required this.redirectUri,
    required this.postLogoutRedirectUri,
  });

  final Uri issuer;
  final String clientId;
  final Uri redirectUri;
  final Uri postLogoutRedirectUri;

  static const String issuerDefine = 'OIDC_ISSUER';
  static const String clientIdDefine = 'OIDC_CLIENT_ID';
  static const String redirectUriDefine = 'OIDC_REDIRECT_URI';
  static const String postLogoutUriDefine = 'OIDC_POST_LOGOUT_URI';

  /// Local Compose Keycloak values (LOCAL_SETUP.md), debug web only.
  static const String localIssuer =
      'http://localhost:8180/realms/school-platform';
  static const String localClientId = 'school-platform-app';
  static const String localWebRedirectUri =
      'http://localhost:3000/auth/callback';
  static const String localWebPostLogoutUri = 'http://localhost:3000/';

  static const String _issuer = String.fromEnvironment(issuerDefine);
  static const String _clientId = String.fromEnvironment(clientIdDefine);
  static const String _redirectUri = String.fromEnvironment(redirectUriDefine);
  static const String _postLogoutUri = String.fromEnvironment(
    postLogoutUriDefine,
  );

  /// Resolves the configuration. Explicit defines always win; without one,
  /// the local defaults are used only for debug web builds; anything else
  /// fails fast. A release build requires an https issuer, and on web https
  /// redirect URIs as well. Mobile redirect URIs use the app's private
  /// scheme (ADR-014; placeholder until Q-SEC-5).
  static AuthConfig resolve({
    required String issuer,
    required String clientId,
    required String redirectUri,
    required String postLogoutUri,
    required bool isWeb,
    required bool isDebug,
    required bool isRelease,
  }) {
    final bool defaults = isWeb && isDebug;
    String pick(String value, String define, String localDefault) {
      final String trimmed = value.trim();
      if (trimmed.isNotEmpty) {
        return trimmed;
      }
      if (defaults) {
        return localDefault;
      }
      throw MissingAuthConfigException(define);
    }

    final Uri issuerUri = AppConfig.requireHttpUrl(
      pick(issuer, issuerDefine, localIssuer),
      issuerDefine,
      isRelease: isRelease,
    );
    final String client = pick(clientId, clientIdDefine, localClientId);
    final Uri redirect = _redirect(
      pick(redirectUri, redirectUriDefine, localWebRedirectUri),
      redirectUriDefine,
      isWeb: isWeb,
      isRelease: isRelease,
    );
    final Uri postLogout = _redirect(
      pick(postLogoutUri, postLogoutUriDefine, localWebPostLogoutUri),
      postLogoutUriDefine,
      isWeb: isWeb,
      isRelease: isRelease,
    );
    return AuthConfig(
      issuer: issuerUri,
      clientId: client,
      redirectUri: redirect,
      postLogoutRedirectUri: postLogout,
    );
  }

  static Uri _redirect(
    String value,
    String define, {
    required bool isWeb,
    required bool isRelease,
  }) {
    if (isWeb) {
      return AppConfig.requireHttpUrl(value, define, isRelease: isRelease);
    }
    final Uri? uri = Uri.tryParse(value);
    if (uri == null ||
        !uri.hasScheme ||
        uri.hasQuery ||
        uri.hasFragment ||
        uri.scheme == 'http' ||
        uri.scheme == 'javascript') {
      throw InvalidConfigUrlException(define, 'is not a valid app redirect');
    }
    return uri;
  }

  /// Resolved lazily so importing this class never throws.
  static AuthConfig get current => resolve(
    issuer: _issuer,
    clientId: _clientId,
    redirectUri: _redirectUri,
    postLogoutUri: _postLogoutUri,
    isWeb: kIsWeb,
    isDebug: kDebugMode,
    isRelease: kReleaseMode,
  );

  @override
  String toString() => 'AuthConfig(issuer: $issuer, clientId: $clientId)';
}
