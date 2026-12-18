import 'dart:async';

import 'package:school_api_client/school_api_client.dart';
import 'package:school_platform/core/errors/api_failure.dart';
import 'package:school_platform/features/academic_structure/data/academic_structure_repository.dart';

// Synthetic data only (no real school, student or guardian).

Map<String, Object?> yearJson({
  int id = 1,
  String name = '2026-27',
  String startsOn = '2026-04-01',
  String endsOn = '2027-03-31',
  bool isCurrent = true,
  String status = 'ACTIVE',
  int version = 1,
}) => <String, Object?>{
  'id': id,
  'name': name,
  'startsOn': startsOn,
  'endsOn': endsOn,
  'isCurrent': isCurrent,
  'status': status,
  'version': version,
};

Map<String, Object?> yearPageJson(List<Map<String, Object?>> items) =>
    <String, Object?>{
      'items': items,
      'page': <String, Object?>{
        'page': 0,
        'size': 100,
        'totalElements': items.length,
        'totalPages': 1,
      },
    };

Map<String, Object?> gradeJson({
  int id = 21,
  String code = '1',
  String name = 'Class 1',
  int displayOrder = 1,
  String status = 'ACTIVE',
  int version = 1,
}) => <String, Object?>{
  'id': id,
  'code': code,
  'name': name,
  'displayOrder': displayOrder,
  'status': status,
  'version': version,
};

Map<String, Object?> sectionJson({
  int id = 31,
  int academicYearId = 1,
  int gradeLevelId = 21,
  int campusId = 10,
  String name = 'A',
  int? capacity = 40,
  String status = 'ACTIVE',
  int version = 1,
}) => <String, Object?>{
  'id': id,
  'academicYearId': academicYearId,
  'gradeLevelId': gradeLevelId,
  'campusId': campusId,
  'name': name,
  'capacity': ?capacity,
  'status': status,
  'version': version,
};

Map<String, Object?> subjectJson({
  int id = 41,
  String code = 'ENG',
  String name = 'English',
  String? description,
  String status = 'ACTIVE',
  int version = 1,
}) => <String, Object?>{
  'id': id,
  'code': code,
  'name': name,
  'description': ?description,
  'status': status,
  'isActive': status == 'ACTIVE',
  'version': version,
};

AcademicYear yearOf(Map<String, Object?> json) =>
    standardSerializers.deserializeWith(AcademicYear.serializer, json)!;

GradeLevel gradeOf(Map<String, Object?> json) =>
    standardSerializers.deserializeWith(GradeLevel.serializer, json)!;

Section sectionOf(Map<String, Object?> json) =>
    standardSerializers.deserializeWith(Section.serializer, json)!;

Subject subjectOf(Map<String, Object?> json) =>
    standardSerializers.deserializeWith(Subject.serializer, json)!;

/// Repository fake: canned lists, records every call, supports a queued
/// failure and a write gate.
class FakeAcademicStructureRepository implements AcademicStructureRepository {
  FakeAcademicStructureRepository({
    List<AcademicYear>? years,
    List<GradeLevel>? grades,
    List<Section>? sections,
    List<Subject>? subjects,
  }) : years =
           years ??
           <AcademicYear>[
             yearOf(yearJson()),
             yearOf(
               yearJson(
                 id: 2,
                 name: '2027-28',
                 startsOn: '2027-04-01',
                 endsOn: '2028-03-31',
                 isCurrent: false,
                 status: 'PLANNED',
               ),
             ),
             yearOf(
               yearJson(
                 id: 3,
                 name: '2025-26',
                 startsOn: '2025-04-01',
                 endsOn: '2026-03-31',
                 isCurrent: false,
                 status: 'ARCHIVED',
               ),
             ),
           ],
       grades =
           grades ??
           <GradeLevel>[
             gradeOf(gradeJson()),
             gradeOf(
               gradeJson(
                 id: 22,
                 code: '2',
                 name: 'Class 2',
                 displayOrder: 2,
                 status: 'INACTIVE',
               ),
             ),
           ],
       sections =
           sections ??
           <Section>[
             sectionOf(sectionJson()),
             sectionOf(
               sectionJson(id: 32, name: 'B', capacity: null, version: 2),
             ),
           ],
       subjects =
           subjects ??
           <Subject>[
             subjectOf(subjectJson(description: 'Language')),
             subjectOf(
               subjectJson(
                 id: 42,
                 code: 'HIN',
                 name: 'Hindi',
                 status: 'INACTIVE',
               ),
             ),
           ];

  List<AcademicYear> years;
  List<GradeLevel> grades;
  List<Section> sections;
  List<Subject> subjects;

  /// Thrown by the next list call (any list), then cleared.
  ApiFailure? listFailure;

  /// Thrown by the next write, then cleared.
  ApiFailure? writeFailure;

  /// Holds writes until completed.
  Completer<void>? writeGate;

  int yearLists = 0;
  int gradeLists = 0;
  int sectionLists = 0;
  int subjectLists = 0;
  final List<(int?, int?)> sectionQueries = <(int?, int?)>[];
  final List<String> writes = <String>[];
  final List<AcademicYearCreate> yearCreates = <AcademicYearCreate>[];
  final List<(int, AcademicYearPatch)> yearPatches =
      <(int, AcademicYearPatch)>[];
  final List<GradeLevelCreate> gradeCreates = <GradeLevelCreate>[];
  final List<(int, GradeLevelPatch)> gradePatches = <(int, GradeLevelPatch)>[];
  final List<SectionCreate> sectionCreates = <SectionCreate>[];
  final List<(int, SectionPatch)> sectionPatches = <(int, SectionPatch)>[];
  final List<SubjectCreate> subjectCreates = <SubjectCreate>[];
  final List<(int, SubjectPatch)> subjectPatches = <(int, SubjectPatch)>[];
  final List<(int, int)> currentCommands = <(int, int)>[];
  final List<(int, int)> archiveYearCommands = <(int, int)>[];
  final List<(int, int)> archiveSectionCommands = <(int, int)>[];

  void _list() {
    final ApiFailure? f = listFailure;
    if (f != null) {
      listFailure = null;
      throw f;
    }
  }

  Future<void> _write(String what) async {
    writes.add(what);
    await writeGate?.future;
    final ApiFailure? f = writeFailure;
    if (f != null) {
      writeFailure = null;
      throw f;
    }
  }

  @override
  Future<List<AcademicYear>> listYears() async {
    yearLists++;
    _list();
    return years;
  }

  @override
  Future<AcademicYear> createYear(AcademicYearCreate year) async {
    yearCreates.add(year);
    await _write('createYear');
    final AcademicYear created = yearOf(
      yearJson(
        id: 50,
        name: year.name,
        startsOn: year.startsOn.toString(),
        endsOn: year.endsOn.toString(),
        isCurrent: false,
        status: 'PLANNED',
      ),
    );
    years = <AcademicYear>[...years, created];
    return created;
  }

  @override
  Future<AcademicYear> updateYear(int yearId, AcademicYearPatch patch) async {
    yearPatches.add((yearId, patch));
    await _write('updateYear');
    final AcademicYear current = years.firstWhere(
      (AcademicYear y) => y.id == yearId,
    );
    final AcademicYear updated = current.rebuild(
      (AcademicYearBuilder b) => b
        ..name = patch.name ?? current.name
        ..startsOn = patch.startsOn ?? current.startsOn
        ..endsOn = patch.endsOn ?? current.endsOn
        ..version = current.version + 1,
    );
    years = <AcademicYear>[
      for (final AcademicYear y in years) y.id == yearId ? updated : y,
    ];
    return updated;
  }

  @override
  Future<AcademicYear> setCurrentYear(int yearId, int version) async {
    currentCommands.add((yearId, version));
    await _write('setCurrentYear');
    years = <AcademicYear>[
      for (final AcademicYear y in years)
        y.rebuild(
          (AcademicYearBuilder b) => b
            ..isCurrent = y.id == yearId
            ..status = y.id == yearId ? AcademicYearStatus.ACTIVE : y.status
            ..version = y.version + 1,
        ),
    ];
    return years.firstWhere((AcademicYear y) => y.id == yearId);
  }

  @override
  Future<AcademicYear> archiveYear(int yearId, int version) async {
    archiveYearCommands.add((yearId, version));
    await _write('archiveYear');
    years = <AcademicYear>[
      for (final AcademicYear y in years)
        y.id == yearId
            ? y.rebuild(
                (AcademicYearBuilder b) => b
                  ..status = AcademicYearStatus.ARCHIVED
                  ..version = y.version + 1,
              )
            : y,
    ];
    return years.firstWhere((AcademicYear y) => y.id == yearId);
  }

  @override
  Future<List<GradeLevel>> listGrades() async {
    gradeLists++;
    _list();
    return grades;
  }

  @override
  Future<GradeLevel> createGrade(GradeLevelCreate grade) async {
    gradeCreates.add(grade);
    await _write('createGrade');
    final GradeLevel created = gradeOf(
      gradeJson(
        id: 60,
        code: grade.code,
        name: grade.name,
        displayOrder: grade.displayOrder,
      ),
    );
    grades = <GradeLevel>[...grades, created];
    return created;
  }

  @override
  Future<GradeLevel> updateGrade(int gradeId, GradeLevelPatch patch) async {
    gradePatches.add((gradeId, patch));
    await _write('updateGrade');
    final GradeLevel current = grades.firstWhere(
      (GradeLevel g) => g.id == gradeId,
    );
    final GradeLevel updated = current.rebuild(
      (GradeLevelBuilder b) => b
        ..name = patch.name ?? current.name
        ..displayOrder = patch.displayOrder ?? current.displayOrder
        ..status = patch.status ?? current.status
        ..version = current.version + 1,
    );
    grades = <GradeLevel>[
      for (final GradeLevel g in grades) g.id == gradeId ? updated : g,
    ];
    return updated;
  }

  @override
  Future<List<Section>> listSections({
    int? academicYearId,
    int? gradeLevelId,
  }) async {
    sectionLists++;
    sectionQueries.add((academicYearId, gradeLevelId));
    _list();
    return sections;
  }

  @override
  Future<Section> createSection(SectionCreate section) async {
    sectionCreates.add(section);
    await _write('createSection');
    final Section created = sectionOf(
      sectionJson(
        id: 70,
        academicYearId: section.academicYearId,
        gradeLevelId: section.gradeLevelId,
        campusId: section.campusId,
        name: section.name,
        capacity: section.capacity,
      ),
    );
    sections = <Section>[...sections, created];
    return created;
  }

  @override
  Future<Section> updateSection(int sectionId, SectionPatch patch) async {
    sectionPatches.add((sectionId, patch));
    await _write('updateSection');
    final Section current = sections.firstWhere(
      (Section s) => s.id == sectionId,
    );
    final Section updated = current.rebuild(
      (SectionBuilder b) => b
        ..name = patch.name ?? current.name
        ..campusId = patch.campusId ?? current.campusId
        ..version = current.version + 1,
    );
    sections = <Section>[
      for (final Section s in sections) s.id == sectionId ? updated : s,
    ];
    return updated;
  }

  @override
  Future<Section> archiveSection(int sectionId, int version) async {
    archiveSectionCommands.add((sectionId, version));
    await _write('archiveSection');
    sections = <Section>[
      for (final Section s in sections)
        s.id == sectionId
            ? s.rebuild(
                (SectionBuilder b) => b
                  ..status = SectionStatus.ARCHIVED
                  ..version = s.version + 1,
              )
            : s,
    ];
    return sections.firstWhere((Section s) => s.id == sectionId);
  }

  @override
  Future<List<Subject>> listSubjects() async {
    subjectLists++;
    _list();
    return subjects;
  }

  @override
  Future<Subject> createSubject(SubjectCreate subject) async {
    subjectCreates.add(subject);
    await _write('createSubject');
    final Subject created = subjectOf(
      subjectJson(
        id: 80,
        code: subject.code,
        name: subject.name,
        description: subject.description,
      ),
    );
    subjects = <Subject>[...subjects, created];
    return created;
  }

  @override
  Future<Subject> updateSubject(int subjectId, SubjectPatch patch) async {
    subjectPatches.add((subjectId, patch));
    await _write('updateSubject');
    final Subject current = subjects.firstWhere(
      (Subject s) => s.id == subjectId,
    );
    final SubjectStatus status = patch.status ?? current.status;
    final Subject updated = current.rebuild(
      (SubjectBuilder b) => b
        ..name = patch.name ?? current.name
        ..status = status
        ..isActive = status == SubjectStatus.ACTIVE
        ..version = current.version + 1,
    );
    subjects = <Subject>[
      for (final Subject s in subjects) s.id == subjectId ? updated : s,
    ];
    return updated;
  }
}
