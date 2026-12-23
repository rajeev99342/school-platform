import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_api_client/school_api_client.dart';

import '../../../core/errors/api_failure.dart';
import '../../../core/network/api_call.dart';
import '../../../core/network/api_client_provider.dart';
import '../../../core/tenancy/active_school_controller.dart';

/// The school profile and its campuses (ADR-027), over the generated SDK.
///
/// Every call sends `X-School-Id` from the active selection, read at call
/// time. Every failure is thrown as an [ApiFailure]. Both PATCH operations
/// are sent by the generated client as `application/merge-patch+json`; the
/// patches are built by the caller with only the changed fields (a null
/// builder field is omitted, `""` clears an optional field).
class SchoolProfileRepository {
  SchoolProfileRepository(this._api, this._schoolId);

  final DefaultApi _api;
  final int Function() _schoolId;

  /// Campuses are few (single-campus pilot): one page of this size is read.
  static const int campusPageSize = 100;

  Future<SchoolProfile> getProfile() => callApi(
    () => _api.getSchoolProfile(xSchoolId: _schoolId()),
    'GET /school/profile',
  );

  Future<SchoolProfile> updateProfile(SchoolProfilePatch patch) => callApi(
    () => _api.updateSchoolProfile(
      xSchoolId: _schoolId(),
      schoolProfilePatch: patch,
    ),
    'PATCH /school/profile',
  );

  /// Sets the permanent school code once (ADR-029), sent exactly as given
  /// (never trimmed or upper-cased here) with the profile [version] last
  /// read. Returns the updated profile with `codeFinalizedAt` set.
  Future<SchoolProfile> finalizeCode({
    required String code,
    required int version,
  }) => callApi(
    () => _api.finalizeSchoolCode(
      xSchoolId: _schoolId(),
      schoolCodeFinalization: SchoolCodeFinalization(
        (SchoolCodeFinalizationBuilder b) => b
          ..code = code
          ..version = version,
      ),
    ),
    'POST /school/code-finalization',
  );

  /// The campuses, default first, then by code (the server's order).
  Future<List<Campus>> listCampuses() async {
    final CampusPage page = await callApi(
      () => _api.listCampuses(
        xSchoolId: _schoolId(),
        page: 0,
        size: campusPageSize,
      ),
      'GET /campuses',
    );
    return page.items.toList(growable: false);
  }

  Future<Campus> createCampus(CampusCreate campus) => callApi(
    () => _api.createCampus(xSchoolId: _schoolId(), campusCreate: campus),
    'POST /campuses',
  );

  Future<Campus> updateCampus(int campusId, CampusPatch patch) => callApi(
    () => _api.updateCampus(
      xSchoolId: _schoolId(),
      campusId: campusId,
      campusPatch: patch,
    ),
    'PATCH /campuses/{id}',
  );
}

final Provider<SchoolProfileRepository> schoolProfileRepositoryProvider =
    Provider<SchoolProfileRepository>(
      (Ref ref) => SchoolProfileRepository(
        ref.watch(schoolApiClientProvider).getDefaultApi(),
        () => requireActiveSchoolId(ref),
      ),
    );
