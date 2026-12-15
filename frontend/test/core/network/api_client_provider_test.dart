import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:school_platform/core/config/app_config.dart';
import 'package:school_platform/core/network/api_client_provider.dart';

void main() {
  test('generated API client uses AppConfig.apiBaseUrl', () {
    final ProviderContainer container = ProviderContainer();
    addTearDown(container.dispose);

    final String baseUrl = container
        .read(schoolApiClientProvider)
        .dio
        .options
        .baseUrl;

    expect(baseUrl, AppConfig.apiBaseUrl);
  });
}
