import 'package:flutter_test/flutter_test.dart';
import 'package:school_platform/core/config/app_config.dart';

void main() {
  String resolve(String define, {required bool isWeb, required bool isDebug}) =>
      AppConfig.resolveApiBaseUrl(
        define: define,
        isWeb: isWeb,
        isDebug: isDebug,
      );

  test('explicit define always wins', () {
    const String url = 'https://api.example.invalid/api/v1';
    for (final bool web in <bool>[true, false]) {
      for (final bool debug in <bool>[true, false]) {
        expect(resolve(url, isWeb: web, isDebug: debug), url);
      }
    }
  });

  test('debug web without define uses localhost default', () {
    expect(
      resolve('', isWeb: true, isDebug: true),
      AppConfig.localWebDefaultApiBaseUrl,
    );
  });

  test('non-web, release web or blank define without value fails fast', () {
    expect(
      () => resolve('', isWeb: false, isDebug: true),
      throwsA(isA<MissingApiBaseUrlException>()),
    );
    expect(
      () => resolve('', isWeb: false, isDebug: false),
      throwsA(isA<MissingApiBaseUrlException>()),
    );
    expect(
      () => resolve('  ', isWeb: true, isDebug: false),
      throwsA(isA<MissingApiBaseUrlException>()),
    );
  });

  test('error message tells how to configure API_BASE_URL', () {
    expect(
      const MissingApiBaseUrlException().toString(),
      contains('--dart-define=API_BASE_URL'),
    );
  });

  test(
    'importing/using AppConfig does not throw unless apiBaseUrl is read',
    () {
      expect(AppConfig.appName, isNotEmpty);
    },
  );
}
