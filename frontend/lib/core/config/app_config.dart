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
  /// used only for debug web builds; every other case fails fast.
  static String resolveApiBaseUrl({
    required String define,
    required bool isWeb,
    required bool isDebug,
  }) {
    final String explicit = define.trim();
    if (explicit.isNotEmpty) {
      return explicit;
    }
    if (isWeb && isDebug) {
      return localWebDefaultApiBaseUrl;
    }
    throw const MissingApiBaseUrlException();
  }

  /// Resolved lazily so importing this class never throws (e.g. in VM tests).
  static String get apiBaseUrl => resolveApiBaseUrl(
    define: _apiBaseUrlDefine,
    isWeb: kIsWeb,
    isDebug: kDebugMode,
  );

  static const String appName = 'School Platform';
}
