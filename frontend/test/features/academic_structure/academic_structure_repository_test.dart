import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:school_api_client/school_api_client.dart';
import 'package:school_platform/core/errors/api_failure.dart';
import 'package:school_platform/features/academic_structure/data/academic_structure_repository.dart';
import 'package:school_platform/features/academic_structure/domain/academic_forms.dart';

import '../../support/academic_fixtures.dart';
import '../../support/fake_http_adapter.dart';

void main() {
  late FakeHttpAdapter adapter;
  late AcademicStructureRepository repository;
  int schoolId = 7;

  void setUpWith(List<CannedResponse> responses) {
    adapter = FakeHttpAdapter(responses);
    final SchoolApiClient client = SchoolApiClient(
      basePathOverride: 'https://api.example.invalid/api/v1',
    );
    client.dio.httpClientAdapter = adapter;
    repository = AcademicStructureRepository(
      client.getDefaultApi(),
      () => schoolId,
    );
  }

  setUp(() => schoolId = 7);

  RequestOptions lastRequest() => adapter.requests.last;
  Map<String, Object?> lastBody() =>
      jsonDecode(adapter.bodies.last!) as Map<String, Object?>;
  String? header(RequestOptions r, String name) => r.headers.entries
      .where((MapEntry<String, dynamic> e) => e.key.toLowerCase() == name)
      .map((MapEntry<String, dynamic> e) => '${e.value}')
      .firstOrNull;

  group('academic years', () {
    test('listYears reads one page of 100 with X-School-Id', () async {
      setUpWith(<CannedResponse>[
        CannedResponse(
          200,
          yearPageJson(<Map<String, Object?>>[
            yearJson(),
            yearJson(id: 2, name: '2027-28', isCurrent: false),
          ]),
        ),
      ]);

      final List<AcademicYear> years = await repository.listYears();

      expect(years.map((AcademicYear y) => y.name), <String>[
        '2026-27',
        '2027-28',
      ]);
      expect(lastRequest().method, 'GET');
      expect(lastRequest().uri.path, '/api/v1/academic-years');
      expect(lastRequest().uri.queryParameters, <String, String>{
        'page': '0',
        'size': '100',
      });
      expect(header(lastRequest(), 'x-school-id'), '7');
    });

    test('the school id is read at call time', () async {
      setUpWith(<CannedResponse>[CannedResponse(200, yearPageJson(const []))]);
      await repository.listYears();
      schoolId = 8;
      await repository.listYears();
      expect(header(adapter.requests[0], 'x-school-id'), '7');
      expect(header(adapter.requests[1], 'x-school-id'), '8');
    });

    test('createYear is JSON with dates, no isCurrent', () async {
      setUpWith(<CannedResponse>[CannedResponse(201, yearJson(id: 5))]);

      await repository.createYear(
        yearCreate(<String, String>{
          YearFields.name: '2028-29',
          YearFields.startsOn: '2028-04-01',
          YearFields.endsOn: '2029-03-31',
        }),
      );

      expect(lastRequest().method, 'POST');
      expect(lastRequest().uri.path, '/api/v1/academic-years');
      expect(lastRequest().contentType, 'application/json');
      expect(lastBody(), <String, Object?>{
        'name': '2028-29',
        'startsOn': '2028-04-01',
        'endsOn': '2029-03-31',
      });
    });

    test('updateYear is a merge patch of version and changed fields', () async {
      setUpWith(<CannedResponse>[CannedResponse(200, yearJson(version: 4))]);
      final AcademicYear year = yearOf(yearJson(version: 3));

      await repository.updateYear(
        1,
        yearPatch(year, <String, String>{
          ...yearFormValues(year),
          YearFields.endsOn: '2027-04-15',
        })!,
      );

      expect(lastRequest().method, 'PATCH');
      expect(lastRequest().uri.path, '/api/v1/academic-years/1');
      expect(lastRequest().contentType, 'application/merge-patch+json');
      expect(lastBody(), <String, Object?>{
        'version': 3,
        'endsOn': '2027-04-15',
      });
    });

    test('set current and archive POST a versioned command', () async {
      setUpWith(<CannedResponse>[CannedResponse(200, yearJson())]);

      await repository.setCurrentYear(2, 6);
      expect(lastRequest().method, 'POST');
      expect(lastRequest().uri.path, '/api/v1/academic-years/2/current');
      expect(lastBody(), <String, Object?>{'version': 6});

      await repository.archiveYear(3, 9);
      expect(lastRequest().uri.path, '/api/v1/academic-years/3/archive');
      expect(lastBody(), <String, Object?>{'version': 9});
      expect(header(lastRequest(), 'x-school-id'), '7');
    });
  });

  group('grade levels', () {
    test('listGrades returns the array in server order', () async {
      setUpWith(<CannedResponse>[
        CannedResponse(200, <Object?>[
          gradeJson(),
          gradeJson(id: 22, code: '2', displayOrder: 2),
        ]),
      ]);

      final List<GradeLevel> grades = await repository.listGrades();

      expect(grades.map((GradeLevel g) => g.code), <String>['1', '2']);
      expect(lastRequest().uri.path, '/api/v1/grade-levels');
      expect(header(lastRequest(), 'x-school-id'), '7');
    });

    test('createGrade sends code, name and order', () async {
      setUpWith(<CannedResponse>[CannedResponse(201, gradeJson())]);

      await repository.createGrade(
        gradeCreate(<String, String>{
          GradeFields.code: 'NUR',
          GradeFields.name: 'Nursery',
          GradeFields.displayOrder: '0',
        }),
      );

      expect(lastBody(), <String, Object?>{
        'code': 'NUR',
        'name': 'Nursery',
        'displayOrder': 0,
      });
    });

    test(
      'updateGrade: changed fields only; status patch has no code',
      () async {
        setUpWith(<CannedResponse>[CannedResponse(200, gradeJson())]);
        final GradeLevel grade = gradeOf(gradeJson(version: 2));

        await repository.updateGrade(
          21,
          gradePatch(grade, <String, String>{
            ...gradeFormValues(grade),
            GradeFields.displayOrder: '7',
          })!,
        );
        expect(lastRequest().method, 'PATCH');
        expect(lastRequest().uri.path, '/api/v1/grade-levels/21');
        expect(lastRequest().contentType, 'application/merge-patch+json');
        expect(lastBody(), <String, Object?>{'version': 2, 'displayOrder': 7});

        await repository.updateGrade(
          21,
          gradeStatusPatch(grade, GradeLevelStatus.INACTIVE),
        );
        expect(lastBody(), <String, Object?>{
          'version': 2,
          'status': 'INACTIVE',
        });
      },
    );
  });

  group('sections', () {
    test('listSections sends the year and grade filters', () async {
      setUpWith(<CannedResponse>[
        CannedResponse(200, <Object?>[sectionJson()]),
      ]);

      final List<Section> sections = await repository.listSections(
        academicYearId: 1,
        gradeLevelId: 21,
      );

      expect(sections.single.name, 'A');
      expect(lastRequest().uri.path, '/api/v1/sections');
      expect(lastRequest().uri.queryParameters, <String, String>{
        'academicYearId': '1',
        'gradeLevelId': '21',
      });
    });

    test('listSections without filters sends none', () async {
      setUpWith(<CannedResponse>[const CannedResponse(200, <Object?>[])]);
      await repository.listSections();
      expect(lastRequest().uri.queryParameters, isEmpty);
    });

    test('createSection omits an empty capacity', () async {
      setUpWith(<CannedResponse>[CannedResponse(201, sectionJson())]);

      await repository.createSection(
        sectionCreate(<String, String>{
          SectionFields.academicYearId: '1',
          SectionFields.gradeLevelId: '21',
          SectionFields.campusId: '10',
          SectionFields.name: 'C',
          SectionFields.capacity: '',
        }),
      );

      expect(lastBody(), <String, Object?>{
        'academicYearId': 1,
        'gradeLevelId': 21,
        'campusId': 10,
        'name': 'C',
      });
    });

    test('updateSection: emptied capacity is sent as 0; year and grade are '
        'never sent', () async {
      setUpWith(<CannedResponse>[CannedResponse(200, sectionJson())]);
      final Section section = sectionOf(sectionJson(version: 3));

      await repository.updateSection(
        31,
        sectionPatch(section, <String, String>{
          ...sectionFormValues(section),
          SectionFields.capacity: '',
          SectionFields.campusId: '11',
        })!,
      );

      expect(lastRequest().method, 'PATCH');
      expect(lastRequest().uri.path, '/api/v1/sections/31');
      expect(lastRequest().contentType, 'application/merge-patch+json');
      expect(lastBody(), <String, Object?>{
        'version': 3,
        'capacity': 0,
        'campusId': 11,
      });
    });

    test('archiveSection posts a versioned command', () async {
      setUpWith(<CannedResponse>[CannedResponse(200, sectionJson())]);
      await repository.archiveSection(31, 4);
      expect(lastRequest().uri.path, '/api/v1/sections/31/archive');
      expect(lastBody(), <String, Object?>{'version': 4});
    });
  });

  group('subjects', () {
    test('listSubjects, createSubject and updateSubject', () async {
      setUpWith(<CannedResponse>[
        CannedResponse(200, <Object?>[subjectJson()]),
      ]);
      expect((await repository.listSubjects()).single.code, 'ENG');
      expect(lastRequest().uri.path, '/api/v1/subjects');

      setUpWith(<CannedResponse>[CannedResponse(201, subjectJson())]);
      await repository.createSubject(
        subjectCreate(<String, String>{
          SubjectFields.code: 'ART',
          SubjectFields.name: 'Art',
          SubjectFields.description: '',
        }),
      );
      expect(lastBody(), <String, Object?>{'code': 'ART', 'name': 'Art'});

      setUpWith(<CannedResponse>[CannedResponse(200, subjectJson())]);
      final Subject subject = sectionlessSubject();
      await repository.updateSubject(
        41,
        subjectPatch(subject, <String, String>{
          ...subjectFormValues(subject),
          SubjectFields.description: '',
        })!,
      );
      expect(lastRequest().method, 'PATCH');
      expect(lastRequest().uri.path, '/api/v1/subjects/41');
      expect(lastRequest().contentType, 'application/merge-patch+json');
      expect(lastBody(), <String, Object?>{'version': 2, 'description': ''});

      await repository.updateSubject(
        41,
        subjectStatusPatch(subject, SubjectStatus.INACTIVE),
      );
      expect(lastBody(), <String, Object?>{'version': 2, 'status': 'INACTIVE'});
    });
  });

  group('error mapping', () {
    Future<ApiFailure> failureOf(CannedResponse response) async {
      setUpWith(<CannedResponse>[response]);
      try {
        await repository.setCurrentYear(1, 1);
      } on ApiFailure catch (f) {
        return f;
      }
      fail('expected an ApiFailure');
    }

    final Map<String, (int, ApiFailureKind)> cases =
        <String, (int, ApiFailureKind)>{
          'VALIDATION_FAILED': (400, ApiFailureKind.validation),
          'PERMISSION_DENIED': (403, ApiFailureKind.permissionDenied),
          'NOT_FOUND': (404, ApiFailureKind.notFound),
          'VERSION_CONFLICT': (409, ApiFailureKind.versionConflict),
          'DUPLICATE_CODE': (409, ApiFailureKind.duplicateCode),
          'DUPLICATE_NAME': (409, ApiFailureKind.duplicateName),
          'DUPLICATE_DISPLAY_ORDER': (
            409,
            ApiFailureKind.duplicateDisplayOrder,
          ),
          'ACADEMIC_YEAR_OVERLAP': (409, ApiFailureKind.academicYearOverlap),
          'ACADEMIC_YEAR_STATE_CONFLICT': (409, ApiFailureKind.stateConflict),
          'SECTION_STATE_CONFLICT': (409, ApiFailureKind.stateConflict),
          'SOMETHING_NEW': (500, ApiFailureKind.unknown),
        };
    cases.forEach((String code, (int, ApiFailureKind) c) {
      test('$code -> ${c.$2}', () async {
        final ApiFailure f = await failureOf(
          CannedResponse(c.$1, problemJson(c.$1, code, detail: 'why')),
        );
        expect(f.kind, c.$2);
        expect(f.code, code);
      });
    });

    test('field errors are kept by field name', () async {
      final ApiFailure f = await failureOf(
        CannedResponse(
          409,
          problemJson(
            409,
            'ACADEMIC_YEAR_OVERLAP',
            fieldErrors: <String, String>{
              'startsOn': 'overlaps',
              'endsOn': 'overlaps',
            },
          ),
        ),
      );
      expect(f.fieldErrors.keys, <String>['startsOn', 'endsOn']);
    });

    test('a connection error is a network failure', () async {
      setUpWith(<CannedResponse>[]);
      adapter.handler = (RequestOptions o) async => throw DioException(
        requestOptions: o,
        type: DioExceptionType.connectionError,
      );
      await expectLater(
        repository.listYears(),
        throwsA(
          isA<ApiFailure>().having(
            (ApiFailure f) => f.kind,
            'kind',
            ApiFailureKind.network,
          ),
        ),
      );
    });
  });
}

Subject sectionlessSubject() =>
    subjectOf(subjectJson(description: 'Language', version: 2));
