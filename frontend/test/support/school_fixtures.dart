import 'dart:async';

import 'package:school_api_client/school_api_client.dart';
import 'package:school_platform/core/errors/api_failure.dart';
import 'package:school_platform/features/school_profile/data/school_profile_repository.dart';

/// Synthetic school profile JSON (no real school).
Map<String, Object?> profileJson({
  int version = 3,
  String name = 'Synthetic Public School',
  String? shortName = 'SPS',
  String board = 'CBSE',
  String? managementType,
  int? establishedYear,
  String? contactPhone,
  String? website,
  String code = 'SPS-001',
  String? codeFinalizedAt,
}) => <String, Object?>{
  'id': 1,
  'code': code,
  'codeFinalizedAt': ?codeFinalizedAt,
  'name': name,
  'shortName': ?shortName,
  'board': board,
  'managementType': ?managementType,
  'establishedYear': ?establishedYear,
  'contactPhone': ?contactPhone,
  'website': ?website,
  'timezone': 'Asia/Kolkata',
  'defaultLanguage': 'en',
  'status': 'ACTIVE',
  'version': version,
};

Map<String, Object?> campusJson({
  int id = 10,
  String code = 'MAIN',
  String name = 'Main Campus',
  bool isDefault = true,
  String status = 'ACTIVE',
  int version = 1,
  String? city = 'Bengaluru',
  String? state = 'KA',
  String? pinCode = '560001',
}) => <String, Object?>{
  'id': id,
  'code': code,
  'name': name,
  'address': <String, Object?>{
    'city': ?city,
    'state': ?state,
    'pinCode': ?pinCode,
  },
  'isDefault': isDefault,
  'status': status,
  'version': version,
};

Map<String, Object?> campusPageJson(List<Map<String, Object?>> items) =>
    <String, Object?>{
      'items': items,
      'page': <String, Object?>{
        'page': 0,
        'size': 100,
        'totalElements': items.length,
        'totalPages': 1,
      },
    };

SchoolProfile profileOf(Map<String, Object?> json) =>
    standardSerializers.deserializeWith(SchoolProfile.serializer, json)!;

Campus campusOf(Map<String, Object?> json) =>
    standardSerializers.deserializeWith(Campus.serializer, json)!;

/// Repository fake: canned values or failures, records every call.
class FakeSchoolProfileRepository implements SchoolProfileRepository {
  FakeSchoolProfileRepository({SchoolProfile? profile, List<Campus>? campuses})
    : profile = profile ?? profileOf(profileJson()),
      campuses = campuses ?? <Campus>[campusOf(campusJson())];

  SchoolProfile profile;
  List<Campus> campuses;

  /// Thrown by the next call of the matching kind, then cleared.
  ApiFailure? loadFailure;
  ApiFailure? listFailure;
  ApiFailure? writeFailure;

  /// Holds writes until completed.
  Completer<void>? writeGate;

  int loads = 0;
  int lists = 0;
  final List<SchoolProfilePatch> profilePatches = <SchoolProfilePatch>[];
  final List<CampusCreate> creates = <CampusCreate>[];
  final List<(int, CampusPatch)> campusPatches = <(int, CampusPatch)>[];
  final List<(String, int)> finalizations = <(String, int)>[];

  /// Thrown by the next finalizations in order (one per call), then empty.
  final List<ApiFailure> finalizeFailures = <ApiFailure>[];

  /// The `codeFinalizedAt` a successful finalization sets.
  DateTime finalizedAt = DateTime.utc(2026, 12, 18, 12);

  /// What a successful profile PATCH returns; defaults to [profile] with
  /// the patched name and a bumped version.
  SchoolProfile Function(SchoolProfilePatch patch)? onUpdateProfile;

  @override
  Future<SchoolProfile> getProfile() async {
    loads++;
    final ApiFailure? f = loadFailure;
    if (f != null) {
      loadFailure = null;
      throw f;
    }
    return profile;
  }

  @override
  Future<List<Campus>> listCampuses() async {
    lists++;
    final ApiFailure? f = listFailure;
    if (f != null) {
      listFailure = null;
      throw f;
    }
    return campuses;
  }

  Future<void> _write() async {
    await writeGate?.future;
    final ApiFailure? f = writeFailure;
    if (f != null) {
      writeFailure = null;
      throw f;
    }
  }

  @override
  Future<SchoolProfile> updateProfile(SchoolProfilePatch patch) async {
    profilePatches.add(patch);
    await _write();
    profile =
        onUpdateProfile?.call(patch) ??
        profile.rebuild(
          (SchoolProfileBuilder b) => b
            ..name = patch.name ?? profile.name
            ..version = profile.version + 1,
        );
    return profile;
  }

  @override
  Future<SchoolProfile> finalizeCode({
    required String code,
    required int version,
  }) async {
    finalizations.add((code, version));
    await writeGate?.future;
    if (finalizeFailures.isNotEmpty) {
      throw finalizeFailures.removeAt(0);
    }
    profile = profile.rebuild(
      (SchoolProfileBuilder b) => b
        ..code = code
        ..codeFinalizedAt = finalizedAt
        ..version = profile.version + 1,
    );
    return profile;
  }

  @override
  Future<Campus> createCampus(CampusCreate campus) async {
    creates.add(campus);
    await _write();
    final Campus created = campusOf(
      campusJson(
        id: 99,
        code: campus.code,
        name: campus.name,
        isDefault: false,
      ),
    );
    campuses = <Campus>[...campuses, created];
    return created;
  }

  @override
  Future<Campus> updateCampus(int campusId, CampusPatch patch) async {
    campusPatches.add((campusId, patch));
    await _write();
    final Campus current = campuses.firstWhere((Campus c) => c.id == campusId);
    final Campus updated = current.rebuild(
      (CampusBuilder b) => b
        ..name = patch.name ?? current.name
        ..status = patch.status ?? current.status
        ..isDefault = patch.isDefault ?? current.isDefault
        ..version = current.version + 1,
    );
    campuses = <Campus>[
      for (final Campus c in campuses) c.id == campusId ? updated : c,
    ];
    return updated;
  }
}
