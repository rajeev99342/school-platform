import 'dart:async';

import 'package:school_api_client/school_api_client.dart';
import 'package:school_platform/core/errors/api_failure.dart';
import 'package:school_platform/features/platform_admin/data/platform_school_repository.dart';

import 'school_fixtures.dart';

/// Synthetic PlatformSchool JSON (no real school). [campus] null leaves the
/// default campus out (a school created before M2-01a).
Map<String, Object?> platformSchoolJson({
  int id = 1,
  String name = 'Synthetic Public School',
  String code = 'TMP-23456789',
  String status = 'ACTIVE',
  int version = 3,
  String? managementType,
  String? codeFinalizedAt,
  Map<String, Object?>? campus = const <String, Object?>{},
}) => <String, Object?>{
  'profile': <String, Object?>{
    ...profileJson(
      version: version,
      name: name,
      managementType: managementType,
    ),
    'id': id,
    'code': code,
    'codeFinalizedAt': ?codeFinalizedAt,
    'status': status,
    'contactPhone': '+919876543210',
  },
  if (campus != null)
    'defaultCampus': campus.isEmpty
        ? campusJson(id: id * 10, name: 'Main campus')
        : campus,
  'createdAt': '2026-12-01T10:00:00Z',
};

Map<String, Object?> platformPageJson(
  List<Map<String, Object?>> items, {
  int page = 0,
  int totalPages = 1,
  int? totalElements,
}) => <String, Object?>{
  'items': items,
  'page': <String, Object?>{
    'page': page,
    'size': 20,
    'totalElements': totalElements ?? items.length,
    'totalPages': totalPages,
  },
};

PlatformSchool platformSchoolOf(Map<String, Object?> json) =>
    standardSerializers.deserializeWith(PlatformSchool.serializer, json)!;

PlatformSchoolPage platformPageOf(Map<String, Object?> json) =>
    standardSerializers.deserializeWith(PlatformSchoolPage.serializer, json)!;

/// Repository fake: an in-memory school list; records every call.
class FakePlatformSchoolRepository implements PlatformSchoolRepository {
  FakePlatformSchoolRepository({List<PlatformSchool>? schools})
    : schools =
          schools ??
          <PlatformSchool>[
            platformSchoolOf(platformSchoolJson()),
            platformSchoolOf(
              platformSchoolJson(
                id: 2,
                name: 'Synthetic Senior School',
                code: 'TMP-ABCDEFGH',
                status: 'SUSPENDED',
              ),
            ),
          ];

  List<PlatformSchool> schools;

  /// Total pages reported by [listSchools].
  int totalPages = 1;

  /// Thrown by the next call of the matching kind, then cleared.
  ApiFailure? listFailure;
  ApiFailure? getFailure;
  ApiFailure? writeFailure;

  /// Thrown by the next default-campus write only.
  ApiFailure? campusFailure;

  /// Holds writes until completed.
  Completer<void>? writeGate;

  final List<int> listedPages = <int>[];
  final List<int> gets = <int>[];
  final List<PlatformSchoolCreate> creates = <PlatformSchoolCreate>[];
  final List<(int, PlatformSchoolPatch)> patches =
      <(int, PlatformSchoolPatch)>[];
  final List<(int, PlatformCampusPatch)> campusPatches =
      <(int, PlatformCampusPatch)>[];

  /// Writes in call order: `school` or `campus`.
  final List<String> writeOrder = <String>[];

  @override
  Future<PlatformSchoolPage> listSchools({int page = 0}) async {
    listedPages.add(page);
    final ApiFailure? f = listFailure;
    if (f != null) {
      listFailure = null;
      throw f;
    }
    return platformPageOf(
      platformPageJson(
        <Map<String, Object?>>[
          for (final PlatformSchool s in schools)
            standardSerializers.serializeWith(PlatformSchool.serializer, s)!
                as Map<String, Object?>,
        ],
        page: page,
        totalPages: totalPages,
      ),
    );
  }

  PlatformSchool _find(int id) =>
      schools.firstWhere((PlatformSchool s) => s.profile.id == id);

  void _put(PlatformSchool school) => schools = <PlatformSchool>[
    for (final PlatformSchool s in schools)
      s.profile.id == school.profile.id ? school : s,
  ];

  @override
  Future<PlatformSchool> getSchool(int schoolId) async {
    gets.add(schoolId);
    final ApiFailure? f = getFailure;
    if (f != null) {
      getFailure = null;
      throw f;
    }
    return _find(schoolId);
  }

  Future<void> _write(String kind, {ApiFailure? only}) async {
    writeOrder.add(kind);
    await writeGate?.future;
    final ApiFailure? f = only ?? writeFailure;
    if (f != null) {
      if (only == null) {
        writeFailure = null;
      }
      throw f;
    }
  }

  @override
  Future<PlatformSchool> createSchool(PlatformSchoolCreate school) async {
    creates.add(school);
    await _write('create');
    final PlatformSchool created = platformSchoolOf(
      platformSchoolJson(id: 99, name: school.name, code: 'TMP-NEW99999'),
    );
    schools = <PlatformSchool>[...schools, created];
    return created;
  }

  @override
  Future<PlatformSchool> updateSchool(
    int schoolId,
    PlatformSchoolPatch patch,
  ) async {
    patches.add((schoolId, patch));
    await _write('school');
    final PlatformSchool current = _find(schoolId);
    final PlatformSchool updated = current.rebuild(
      (PlatformSchoolBuilder b) => b.profile
        ..name = patch.name ?? current.profile.name
        ..shortName = patch.shortName ?? current.profile.shortName
        ..status = patch.status ?? current.profile.status
        ..version = current.profile.version + 1,
    );
    _put(updated);
    return updated;
  }

  @override
  Future<PlatformSchool> updateDefaultCampus(
    int schoolId,
    PlatformCampusPatch patch,
  ) async {
    campusPatches.add((schoolId, patch));
    final ApiFailure? f = campusFailure;
    campusFailure = null;
    await _write('campus', only: f);
    final PlatformSchool current = _find(schoolId);
    final Campus campus = current.defaultCampus!;
    final PlatformSchool updated = current.rebuild(
      (PlatformSchoolBuilder b) => b.defaultCampus
        ..name = patch.name ?? campus.name
        ..version = campus.version + 1,
    );
    _put(updated);
    return updated;
  }
}
