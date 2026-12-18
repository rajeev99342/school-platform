import 'package:flutter_test/flutter_test.dart';
import 'package:school_api_client/school_api_client.dart';
import 'package:school_platform/core/l10n/strings.dart';
import 'package:school_platform/features/academic_structure/domain/academic_forms.dart';

import '../../support/academic_fixtures.dart';

void main() {
  group('parseDate', () {
    test('accepts real dates only', () {
      expect(parseDate('2026-04-01'), Date(2026, 4, 1));
      expect(parseDate('2028-02-29'), Date(2028, 2, 29));
      expect(parseDate('2027-02-29'), isNull);
      expect(parseDate('2026-13-01'), isNull);
      expect(parseDate('2026-4-1'), isNull);
      expect(parseDate(''), isNull);
    });
  });

  group('year form', () {
    Map<String, String> valid() => <String, String>{
      YearFields.name: '2028-29',
      YearFields.startsOn: '2028-04-01',
      YearFields.endsOn: '2029-03-31',
    };

    test('valid values have no errors', () {
      expect(validateYear(valid()), isEmpty);
    });

    test('required, bad date, end not after start, name rules', () {
      expect(validateYear(yearFormValues(null)).keys, <String>[
        YearFields.name,
        YearFields.startsOn,
        YearFields.endsOn,
      ]);
      expect(
        validateYear(<String, String>{
          ...valid(),
          YearFields.startsOn: 'x1',
        })[YearFields.startsOn],
        Strings.errDate,
      );
      expect(
        validateYear(<String, String>{
          ...valid(),
          YearFields.endsOn: '2028-04-01',
        })[YearFields.endsOn],
        Strings.errEndsAfterStart,
      );
      expect(
        validateYear(<String, String>{
          ...valid(),
          YearFields.name: ' 2028 ',
        })[YearFields.name],
        Strings.errEdgeSpaces,
      );
      expect(
        validateYear(<String, String>{
          ...valid(),
          YearFields.name: 'x' * 81,
        })[YearFields.name],
        Strings.errMaxLength(80),
      );
    });

    test('patch is null without changes; names are not trimmed', () {
      final AcademicYear y = yearOf(yearJson());
      expect(yearPatch(y, yearFormValues(y)), isNull);
      final AcademicYearPatch p = yearPatch(y, <String, String>{
        ...yearFormValues(y),
        YearFields.name: '2026-27 ',
      })!;
      expect(p.name, '2026-27 ');
      expect(p.version, 1);
      expect(p.startsOn, isNull);
    });
  });

  group('grade form', () {
    test('code is upper-case, 1-20 characters, checked only when creating', () {
      Map<String, String> v(String code) => <String, String>{
        GradeFields.code: code,
        GradeFields.name: 'Class 1',
        GradeFields.displayOrder: '1',
      };
      expect(validateGrade(v('NUR-1'), creating: true), isEmpty);
      expect(validateGrade(v('1'), creating: true), isEmpty);
      expect(
        validateGrade(v('nur'), creating: true)[GradeFields.code],
        Strings.errGradeCode,
      );
      expect(
        validateGrade(v('-A'), creating: true)[GradeFields.code],
        Strings.errGradeCode,
      );
      expect(
        validateGrade(v('A' * 21), creating: true)[GradeFields.code],
        Strings.errGradeCode,
      );
      expect(
        validateGrade(v(''), creating: true)[GradeFields.code],
        Strings.errRequired,
      );
      expect(validateGrade(v('bad code'), creating: false), isEmpty);
    });

    test('display order is a whole number from 0 to 999', () {
      Map<String, String> v(String o) => <String, String>{
        GradeFields.code: 'A',
        GradeFields.name: 'N',
        GradeFields.displayOrder: o,
      };
      for (final String ok in <String>['0', '999', '12']) {
        expect(validateGrade(v(ok), creating: true), isEmpty, reason: ok);
      }
      for (final String bad in <String>['1000', '-1', '1.5', 'x']) {
        expect(
          validateGrade(v(bad), creating: true)[GradeFields.displayOrder],
          Strings.errDisplayOrder,
          reason: bad,
        );
      }
      expect(
        validateGrade(v(''), creating: true)[GradeFields.displayOrder],
        Strings.errRequired,
      );
    });

    test('patch carries only the changed field; the code never', () {
      final GradeLevel g = gradeOf(gradeJson(version: 4));
      final GradeLevelPatch p = gradePatch(g, <String, String>{
        ...gradeFormValues(g),
        GradeFields.code: 'ZZ',
        GradeFields.name: 'First',
      })!;
      expect(p.name, 'First');
      expect(p.displayOrder, isNull);
      expect(p.version, 4);
    });
  });

  group('section form', () {
    Map<String, String> valid() => <String, String>{
      SectionFields.academicYearId: '1',
      SectionFields.gradeLevelId: '21',
      SectionFields.campusId: '10',
      SectionFields.name: 'A',
      SectionFields.capacity: '',
    };

    test('valid, and the capacity is optional', () {
      expect(validateSection(valid(), creating: true), isEmpty);
    });

    test('year, grade and campus are required when creating', () {
      final Map<String, String> errors = validateSection(
        sectionFormValues(null),
        creating: true,
      );
      expect(
        errors.keys,
        containsAll(<String>[
          SectionFields.academicYearId,
          SectionFields.gradeLevelId,
          SectionFields.campusId,
          SectionFields.name,
        ]),
      );
      expect(
        validateSection(sectionFormValues(null), creating: false).keys,
        isNot(contains(SectionFields.academicYearId)),
      );
    });

    test('name up to 40 characters, not padded; capacity 1 to 200', () {
      expect(
        validateSection(<String, String>{
          ...valid(),
          SectionFields.name: 'A' * 41,
        }, creating: true)[SectionFields.name],
        Strings.errMaxLength(40),
      );
      expect(
        validateSection(<String, String>{
          ...valid(),
          SectionFields.name: 'A ',
        }, creating: true)[SectionFields.name],
        Strings.errEdgeSpaces,
      );
      for (final String bad in <String>['0', '201', '-3', 'x']) {
        expect(
          validateSection(<String, String>{
            ...valid(),
            SectionFields.capacity: bad,
          }, creating: true)[SectionFields.capacity],
          Strings.errCapacity,
          reason: bad,
        );
      }
      for (final String ok in <String>['1', '200']) {
        expect(
          validateSection(<String, String>{
            ...valid(),
            SectionFields.capacity: ok,
          }, creating: true),
          isEmpty,
        );
      }
    });

    test('patch: nothing changed is null; capacity cleared is 0', () {
      final Section s = sectionOf(sectionJson());
      expect(sectionPatch(s, sectionFormValues(s)), isNull);
      expect(
        sectionPatch(s, <String, String>{
          ...sectionFormValues(s),
          SectionFields.capacity: '',
        })!.capacity,
        0,
      );
      final Section noCapacity = sectionOf(sectionJson(capacity: null));
      expect(sectionPatch(noCapacity, sectionFormValues(noCapacity)), isNull);
      expect(
        sectionPatch(noCapacity, <String, String>{
          ...sectionFormValues(noCapacity),
          SectionFields.capacity: '30',
        })!.capacity,
        30,
      );
    });
  });

  group('subject form', () {
    test('code rules and description limit', () {
      Map<String, String> v(String code, {String description = ''}) =>
          <String, String>{
            SubjectFields.code: code,
            SubjectFields.name: 'English',
            SubjectFields.description: description,
          };
      expect(validateSubject(v('ENG'), creating: true), isEmpty);
      expect(
        validateSubject(v('eng'), creating: true)[SubjectFields.code],
        Strings.errSubjectCode,
      );
      expect(
        validateSubject(
          v('ENG', description: 'x' * 501),
          creating: true,
        )[SubjectFields.description],
        Strings.errMaxLength(500),
      );
      expect(
        validateSubject(v('ENG', description: 'x' * 500), creating: true),
        isEmpty,
      );
    });

    test('an emptied description is sent as ""; create leaves it out', () {
      final Subject s = subjectOf(subjectJson(description: 'Language'));
      expect(
        subjectPatch(s, <String, String>{
          ...subjectFormValues(s),
          SubjectFields.description: '',
        })!.description,
        '',
      );
      expect(subjectPatch(s, subjectFormValues(s)), isNull);
      expect(
        subjectCreate(<String, String>{
          SubjectFields.code: 'A',
          SubjectFields.name: 'B',
          SubjectFields.description: '',
        }).description,
        isNull,
      );
    });
  });
}
