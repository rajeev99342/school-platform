import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_api_client/school_api_client.dart';

import '../config/app_config.dart';

/// API base URL for the app. Resolved from [AppConfig.apiBaseUrl] (fails fast
/// when not configured); tests override this provider.
final Provider<String> apiBaseUrlProvider = Provider<String>(
  (Ref ref) => AppConfig.apiBaseUrl,
);

/// Single generated API client for the app.
///
/// Always passes [apiBaseUrlProvider] so the generated `localhost` default
/// is never used implicitly. The Authorization interceptor is added in M1-06
/// alongside OIDC sign-in. There is deliberately no `X-School-Id` interceptor
/// (ADR-020): repositories pass `xSchoolId` explicitly from
/// `requireActiveSchoolId`, so the header has one source.
final Provider<SchoolApiClient> schoolApiClientProvider =
    Provider<SchoolApiClient>(
      (Ref ref) =>
          SchoolApiClient(basePathOverride: ref.watch(apiBaseUrlProvider)),
    );
