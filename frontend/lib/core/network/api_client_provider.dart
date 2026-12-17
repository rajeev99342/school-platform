import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_api_client/school_api_client.dart';

import '../auth/auth_controller.dart';
import '../config/app_config.dart';
import '../tenancy/active_school_controller.dart';
import 'auth_interceptor.dart';
import 'school_access_denied_interceptor.dart';

/// API base URL for the app. Resolved from [AppConfig.apiBaseUrl] (fails fast
/// when not configured); tests override this provider.
final Provider<String> apiBaseUrlProvider = Provider<String>(
  (Ref ref) => AppConfig.apiBaseUrl,
);

/// Transport override for tests (a fake adapter); null in the app.
final Provider<HttpClientAdapter?> httpClientAdapterProvider =
    Provider<HttpClientAdapter?>((Ref ref) => null);

/// The app's interceptors, in order. Passing an explicit list to
/// [SchoolApiClient] means the generated OAuth/Basic/Bearer/ApiKey
/// interceptors are never installed (ADR-021). There is no `X-School-Id`
/// setter and no logging interceptor (ADR-020, ADR-021).
List<Interceptor> appInterceptors(Ref ref, Dio dio) {
  final SchoolSelectionBridge selection = ref.read(
    schoolSelectionBridgeProvider,
  );
  return <Interceptor>[
    AuthInterceptor(
      apiBase: Uri.parse(ref.read(apiBaseUrlProvider)),
      session: ref.read(authControllerProvider.notifier),
      retryClient: () => dio,
    ),
    SchoolAccessDeniedInterceptor(
      currentSchoolId: () => selection.currentSchoolId,
      onDenied: selection.schoolAccessDenied,
    ),
  ];
}

/// Single generated API client for the app, configured from
/// [apiBaseUrlProvider] so the generated `localhost` default is never used.
/// Repositories pass `xSchoolId` explicitly from `requireActiveSchoolId`.
final Provider<SchoolApiClient> schoolApiClientProvider =
    Provider<SchoolApiClient>((Ref ref) {
      final Dio dio = Dio(
        BaseOptions(
          baseUrl: ref.watch(apiBaseUrlProvider),
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 20),
        ),
      );
      final HttpClientAdapter? adapter = ref.watch(httpClientAdapterProvider);
      if (adapter != null) {
        dio.httpClientAdapter = adapter;
      }
      return SchoolApiClient(dio: dio, interceptors: appInterceptors(ref, dio));
    });
