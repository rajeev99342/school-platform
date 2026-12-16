import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:school_platform/core/network/api_client_provider.dart';

void main() {
  test(
    'generated API client uses the configured base URL, not the SDK default',
    () {
      const String configured = 'https://api.example.invalid/api/v1';
      final ProviderContainer container = ProviderContainer(
        overrides: [apiBaseUrlProvider.overrideWithValue(configured)],
      );
      addTearDown(container.dispose);

      final String baseUrl = container
          .read(schoolApiClientProvider)
          .dio
          .options
          .baseUrl;

      expect(baseUrl, configured);
      expect(baseUrl, isNot(contains('localhost')));
    },
  );
}
