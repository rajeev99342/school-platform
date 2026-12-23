import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_api_client/school_api_client.dart';

import '../../../core/errors/api_failure.dart';
import '../../../core/network/api_call.dart';
import '../../../core/network/api_client_provider.dart';
import '../../../core/tenancy/active_school_controller.dart';

/// Academic years, grade levels, sections and subjects (ADR-030), over the
/// generated SDK.
///
/// Every call sends `X-School-Id` from the active selection, read at call
/// time. Every failure is thrown as an [ApiFailure]. PATCH operations are
/// merge patches built by the caller (only changed fields plus `version`).
class AcademicStructureRepository {
  AcademicStructureRepository(this._api, this._schoolId);

  final DefaultApi _api;
  final int Function() _schoolId;

  /// A school has few academic years: one page of this size is read.
  static const int yearPageSize = 100;

  // Academic years

  Future<List<AcademicYear>> listYears() async {
    final AcademicYearPage page = await callApi(
      () => _api.listAcademicYears(
        xSchoolId: _schoolId(),
        page: 0,
        size: yearPageSize,
      ),
      'GET /academic-years',
    );
    return page.items.toList(growable: false);
  }

  Future<AcademicYear> createYear(AcademicYearCreate year) => callApi(
    () => _api.createAcademicYear(
      xSchoolId: _schoolId(),
      academicYearCreate: year,
    ),
    'POST /academic-years',
  );

  Future<AcademicYear> updateYear(int yearId, AcademicYearPatch patch) =>
      callApi(
        () => _api.updateAcademicYear(
          xSchoolId: _schoolId(),
          academicYearId: yearId,
          academicYearPatch: patch,
        ),
        'PATCH /academic-years/{id}',
      );

  Future<AcademicYear> setCurrentYear(int yearId, int version) => callApi(
    () => _api.setCurrentAcademicYear(
      xSchoolId: _schoolId(),
      academicYearId: yearId,
      versionedCommand: _command(version),
    ),
    'POST /academic-years/{id}/current',
  );

  Future<AcademicYear> archiveYear(int yearId, int version) => callApi(
    () => _api.archiveAcademicYear(
      xSchoolId: _schoolId(),
      academicYearId: yearId,
      versionedCommand: _command(version),
    ),
    'POST /academic-years/{id}/archive',
  );

  // Grade levels (the server orders them by display order)

  Future<List<GradeLevel>> listGrades() async {
    final grades = await callApi(
      () => _api.listGradeLevels(xSchoolId: _schoolId()),
      'GET /grade-levels',
    );
    return grades.toList(growable: false);
  }

  Future<GradeLevel> createGrade(GradeLevelCreate grade) => callApi(
    () =>
        _api.createGradeLevel(xSchoolId: _schoolId(), gradeLevelCreate: grade),
    'POST /grade-levels',
  );

  Future<GradeLevel> updateGrade(int gradeId, GradeLevelPatch patch) => callApi(
    () => _api.updateGradeLevel(
      xSchoolId: _schoolId(),
      gradeLevelId: gradeId,
      gradeLevelPatch: patch,
    ),
    'PATCH /grade-levels/{id}',
  );

  // Sections

  /// The sections of [academicYearId] (null: the server's current year),
  /// optionally of one grade. Filtering is done by the server.
  Future<List<Section>> listSections({
    int? academicYearId,
    int? gradeLevelId,
  }) async {
    final sections = await callApi(
      () => _api.listSections(
        xSchoolId: _schoolId(),
        academicYearId: academicYearId,
        gradeLevelId: gradeLevelId,
      ),
      'GET /sections',
    );
    return sections.toList(growable: false);
  }

  Future<Section> createSection(SectionCreate section) => callApi(
    () => _api.createSection(xSchoolId: _schoolId(), sectionCreate: section),
    'POST /sections',
  );

  Future<Section> updateSection(int sectionId, SectionPatch patch) => callApi(
    () => _api.updateSection(
      xSchoolId: _schoolId(),
      sectionId: sectionId,
      sectionPatch: patch,
    ),
    'PATCH /sections/{id}',
  );

  Future<Section> archiveSection(int sectionId, int version) => callApi(
    () => _api.archiveSection(
      xSchoolId: _schoolId(),
      sectionId: sectionId,
      versionedCommand: _command(version),
    ),
    'POST /sections/{id}/archive',
  );

  // Subjects (the server orders them by code)

  Future<List<Subject>> listSubjects() async {
    final subjects = await callApi(
      () => _api.listSubjects(xSchoolId: _schoolId()),
      'GET /subjects',
    );
    return subjects.toList(growable: false);
  }

  Future<Subject> createSubject(SubjectCreate subject) => callApi(
    () => _api.createSubject(xSchoolId: _schoolId(), subjectCreate: subject),
    'POST /subjects',
  );

  Future<Subject> updateSubject(int subjectId, SubjectPatch patch) => callApi(
    () => _api.updateSubject(
      xSchoolId: _schoolId(),
      subjectId: subjectId,
      subjectPatch: patch,
    ),
    'PATCH /subjects/{id}',
  );

  static VersionedCommand _command(int version) =>
      VersionedCommand((VersionedCommandBuilder b) => b..version = version);
}

final Provider<AcademicStructureRepository>
academicStructureRepositoryProvider = Provider<AcademicStructureRepository>(
  (Ref ref) => AcademicStructureRepository(
    ref.watch(schoolApiClientProvider).getDefaultApi(),
    () => requireActiveSchoolId(ref),
  ),
);
