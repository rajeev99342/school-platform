import 'package:flutter/foundation.dart';

/// Thrown when no API base URL can be resolved for the current build.
class MissingApiBaseUrlException implements Exception {
  const MissingApiBaseUrlException();

  @override
  String toString() =>
      'MissingApiBaseUrlException: API_BASE_URL is not configured. '
      'Pass --dart-define=API_BASE_URL=https://<host>/api/v1 to the build or '
      'run command. The localhost default is only allowed for debug web '
      'builds.';
}

/// Thrown when a configured URL is not acceptable for this build (for
/// example plain http in a release build).
class InvalidConfigUrlException implements Exception {
  const InvalidConfigUrlException(this.defineName, this.reason);

  /// The `--dart-define` name, never its value.
  final String defineName;
  final String reason;

  @override
  String toString() => 'InvalidConfigUrlException: $defineName $reason';
}

class AppConfig {
  const AppConfig._();

  static const String _apiBaseUrlDefine = String.fromEnvironment(
    'API_BASE_URL',
  );

  static const String localWebDefaultApiBaseUrl =
      'http://localhost:8080/api/v1';

  /// Resolves the API base URL.
  ///
  /// An explicit [define] always wins. Without one, the localhost default is
  /// used only for debug web builds; every other case fails fast. Release
  /// builds accept only https.
  static String resolveApiBaseUrl({
    required String define,
    required bool isWeb,
    required bool isDebug,
    bool isRelease = false,
  }) {
    final String explicit = define.trim();
    final String resolved;
    if (explicit.isNotEmpty) {
      resolved = explicit;
    } else if (isWeb && isDebug) {
      resolved = localWebDefaultApiBaseUrl;
    } else {
      throw const MissingApiBaseUrlException();
    }
    requireHttpUrl(resolved, 'API_BASE_URL', isRelease: isRelease);
    return resolved;
  }

  /// Checks that [value] is an absolute http(s) URL without user info, query
  /// or fragment; in a release build only https is accepted.
  static Uri requireHttpUrl(
    String value,
    String defineName, {
    required bool isRelease,
  }) {
    final Uri? uri = Uri.tryParse(value);
    if (uri == null ||
        !uri.hasScheme ||
        uri.host.isEmpty ||
        uri.userInfo.isNotEmpty ||
        uri.hasQuery ||
        uri.hasFragment) {
      throw InvalidConfigUrlException(defineName, 'is not an absolute URL');
    }
    if (uri.scheme != 'https' && uri.scheme != 'http') {
      throw InvalidConfigUrlException(defineName, 'must use http(s)');
    }
    if (isRelease && uri.scheme != 'https') {
      throw InvalidConfigUrlException(
        defineName,
        'must use https in a release build',
      );
    }
    return uri;
  }

  /// Resolved lazily so importing this class never throws (e.g. in VM tests).
  static String get apiBaseUrl => resolveApiBaseUrl(
    define: _apiBaseUrlDefine,
    isWeb: kIsWeb,
    isDebug: kDebugMode,
    isRelease: kReleaseMode,
  );

  static const String appName = 'School Platform';
}
