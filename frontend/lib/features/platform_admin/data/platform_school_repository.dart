import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_api_client/school_api_client.dart';

import '../../../core/errors/api_failure.dart';
import '../../../core/network/api_call.dart';
import '../../../core/network/api_client_provider.dart';

/// The Platform Admin's school operations (ADR-028), over the generated
/// SDK. None of them takes or sends `X-School-Id`: the school is the one in
/// the path. Every failure is thrown as an [ApiFailure]. Both PATCH
/// operations are sent by the generated client as
/// `application/merge-patch+json`.
class PlatformSchoolRepository {
  PlatformSchoolRepository(this._api);

  final DefaultApi _api;

  /// Schools per page of the list (server maximum 100).
  static const int pageSize = 20;

  /// One page of schools, sorted by name by the server.
  Future<PlatformSchoolPage> listSchools({int page = 0}) => callApi(
    () => _api.listPlatformSchools(page: page, size: pageSize),
    'GET /platform/schools',
  );

  Future<PlatformSchool> getSchool(int schoolId) => callApi(
    () => _api.getPlatformSchool(schoolId: schoolId),
    'GET /platform/schools/{id}',
  );

  Future<PlatformSchool> createSchool(PlatformSchoolCreate school) => callApi(
    () => _api.createPlatformSchool(platformSchoolCreate: school),
    'POST /platform/schools',
  );

  Future<PlatformSchool> updateSchool(
    int schoolId,
    PlatformSchoolPatch patch,
  ) => callApi(
    () => _api.updatePlatformSchool(
      schoolId: schoolId,
      platformSchoolPatch: patch,
    ),
    'PATCH /platform/schools/{id}',
  );

  Future<PlatformSchool> updateDefaultCampus(
    int schoolId,
    PlatformCampusPatch patch,
  ) => callApi(
    () => _api.updatePlatformSchoolDefaultCampus(
      schoolId: schoolId,
      platformCampusPatch: patch,
    ),
    'PATCH /platform/schools/{id}/default-campus',
  );
}

final Provider<PlatformSchoolRepository> platformSchoolRepositoryProvider =
    Provider<PlatformSchoolRepository>(
      (Ref ref) => PlatformSchoolRepository(
        ref.watch(schoolApiClientProvider).getDefaultApi(),
      ),
    );
