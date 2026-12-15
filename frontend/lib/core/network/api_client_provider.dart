import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_api_client/school_api_client.dart';

import '../config/app_config.dart';

/// Single generated API client for the app.
///
/// Always passes [AppConfig.apiBaseUrl] so the generated `localhost` default
/// is never used implicitly. Auth and tenant (`X-School-Id`) interceptors are
/// added in M1 alongside OIDC sign-in.
final Provider<SchoolApiClient> schoolApiClientProvider =
    Provider<SchoolApiClient>(
      (Ref ref) => SchoolApiClient(basePathOverride: AppConfig.apiBaseUrl),
    );
