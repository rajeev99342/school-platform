import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:school_api_client/school_api_client.dart';
import 'package:school_platform/core/network/api_client_provider.dart';
import 'package:school_platform/core/network/auth_interceptor.dart';
import 'package:school_platform/core/network/school_access_denied_interceptor.dart';

import '../../support/test_container.dart';

void main() {
  test('generated API client uses the configured base URL, not the SDK '
      'default', () {
    final ProviderContainer container = TestHarness().container();

    final String baseUrl = container
        .read(schoolApiClientProvider)
        .dio
        .options
        .baseUrl;

    expect(baseUrl, testApiBase);
    expect(baseUrl, isNot(contains('localhost')));
  });

  test('client is built with the explicit interceptor list only: no '
      'generated OAuth/Basic/Bearer/ApiKey, no logging, no X-School-Id '
      'setter', () {
    final ProviderContainer container = TestHarness().container();
    final List<Interceptor> interceptors = container
        .read(schoolApiClientProvider)
        .dio
        .interceptors
        .toList();

    expect(interceptors.whereType<OAuthInterceptor>(), isEmpty);
    expect(interceptors.whereType<BasicAuthInterceptor>(), isEmpty);
    expect(interceptors.whereType<BearerAuthInterceptor>(), isEmpty);
    expect(interceptors.whereType<ApiKeyAuthInterceptor>(), isEmpty);
    expect(interceptors.whereType<LogInterceptor>(), isEmpty);
    final List<Type> appTypes = interceptors
        .where(
          (Interceptor i) =>
              i is AuthInterceptor || i is SchoolAccessDeniedInterceptor,
        )
        .map((Interceptor i) => i.runtimeType)
        .toList();
    expect(appTypes, <Type>[AuthInterceptor, SchoolAccessDeniedInterceptor]);
    // Only Dio's built-in content-type interceptor besides ours.
    expect(
      interceptors
          .where(
            (Interceptor i) =>
                i is! AuthInterceptor &&
                i is! SchoolAccessDeniedInterceptor &&
                i.runtimeType.toString() != 'ImplyContentTypeInterceptor',
          )
          .toList(),
      isEmpty,
    );
  });
}
