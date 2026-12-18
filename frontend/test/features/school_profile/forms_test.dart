import 'package:flutter_test/flutter_test.dart';
import 'package:school_api_client/school_api_client.dart';
import 'package:school_platform/core/l10n/strings.dart';
import 'package:school_platform/features/school_profile/domain/campus_actions.dart';
import 'package:school_platform/shared/school_config/campus_form.dart';
import 'package:school_platform/shared/school_config/field_rules.dart';
import 'package:school_platform/shared/school_config/profile_form.dart';

import '../../support/school_fixtures.dart';

void main() {
  group('FieldRules', () {
    test('school code (ADR-029): format, --, a letter, TMP-, reserved', () {
      for (final String ok in <String>[
        'SPS-BLR',
        'AB1C',
        'A2345678901234567890',
        'DEV-A',
        'TMPX',
        'TMP1-ABC',
        'ADMIN-1',
      ]) {
        expect(FieldRules.schoolCode(ok), isNull, reason: ok);
      }
      expect(FieldRules.schoolCode(''), Strings.errRequired);
      for (final String bad in <String>[
        'ABC',
        'A23456789012345678901',
        'sps-blr',
        'Sps-Blr',
        '-ABC',
        'ABC-',
        ' ABCD',
        'ABCD ',
        'AB_CD',
      ]) {
        expect(
          FieldRules.schoolCode(bad),
          Strings.errSchoolCodeFormat,
          reason: bad,
        );
      }
      expect(
        FieldRules.schoolCode('AB--CD'),
        Strings.errSchoolCodeDoubleHyphen,
      );
      expect(FieldRules.schoolCode('1234'), Strings.errSchoolCodeLetter);
      expect(FieldRules.schoolCode('12-345'), Strings.errSchoolCodeLetter);
      expect(FieldRules.schoolCode('TMP-ABCD'), Strings.errSchoolCodeTemporary);
      for (final String word in FieldRules.reservedSchoolCodes) {
        final String? error = FieldRules.schoolCode(word);
        // API is 3 letters: too short for the format already.
        expect(
          error,
          word.length < 4
              ? Strings.errSchoolCodeFormat
              : Strings.errSchoolCodeReserved,
          reason: word,
        );
      }
    });

    test('phone: a 10-digit Indian mobile becomes +91; + numbers are kept', () {
      expect(FieldRules.normalizePhone('9876543210'), '+919876543210');
      expect(FieldRules.normalizePhone('98765 43210'), '+919876543210');
      expect(FieldRules.normalizePhone('+14155550123'), '+14155550123');
      expect(FieldRules.normalizePhone('12345'), isNull);
      expect(FieldRules.normalizePhone('5876543210'), isNull);
      expect(FieldRules.normalizePhone('+0123456789'), isNull);
    });

    test('school name: required, 2 to 200, no padding (never trimmed)', () {
      expect(FieldRules.schoolName(''), Strings.errRequired);
      expect(FieldRules.schoolName('A'), Strings.errNameLength);
      expect(FieldRules.schoolName(' Synthetic'), Strings.errEdgeSpaces);
      expect(FieldRules.schoolName('Synthetic '), Strings.errEdgeSpaces);
      expect(FieldRules.schoolName('   '), Strings.errBlank);
      expect(FieldRules.schoolName('A' * 201), Strings.errMaxLength(200));
      expect(FieldRules.schoolName('AB'), isNull);
    });

    test('codes and links', () {
      expect(FieldRules.udiseCode('12345678901'), isNull);
      expect(FieldRules.udiseCode('1234567890'), Strings.errUdise);
      expect(FieldRules.pinCode('560001'), isNull);
      expect(FieldRules.pinCode('060001'), Strings.errPinCode);
      expect(FieldRules.website('http://example.invalid'), isNull);
      expect(FieldRules.website('ftp://example.invalid'), Strings.errWebsite);
      expect(FieldRules.mapUrl('https://maps.example.invalid/x'), isNull);
      expect(
        FieldRules.mapUrl('http://maps.example.invalid'),
        Strings.errMapUrl,
      );
      expect(FieldRules.campusCode('MAIN-2'), isNull);
      expect(FieldRules.campusCode('M'), Strings.errCampusCode);
      expect(FieldRules.campusCode('-MAIN'), Strings.errCampusCode);
      expect(FieldRules.campusCode('main'), Strings.errCampusCode);
    });

    test('established year: 1800 to the current year', () {
      expect(FieldRules.establishedYear('1800', currentYear: 2026), isNull);
      expect(FieldRules.establishedYear('2026', currentYear: 2026), isNull);
      expect(
        FieldRules.establishedYear('2027', currentYear: 2026),
        Strings.errYear(2026),
      );
      expect(
        FieldRules.establishedYear('1799', currentYear: 2026),
        Strings.errYear(2026),
      );
      expect(
        FieldRules.establishedYear('19x0', currentYear: 2026),
        Strings.errYear(2026),
      );
    });
  });

  group('profile form', () {
    final SchoolProfile original = profileOf(
      profileJson(managementType: 'PRIVATE_UNAIDED', establishedYear: 1990),
    );
    Map<String, String> edit(Map<String, String> changes) => <String, String>{
      ...profileFormValues(original),
      ...changes,
    };

    test('no change -> no patch', () {
      expect(profilePatch(original, profileFormValues(original)), isNull);
    });

    test('only changed fields are sent; enums by wire name', () {
      final SchoolProfilePatch patch = profilePatch(
        original,
        edit(<String, String>{
          ProfileFields.board: 'STATE_BOARD',
          ProfileFields.udiseCode: '12345678901',
        }),
      )!;
      expect(patch.version, 3);
      expect(patch.board, SchoolBoard.STATE_BOARD);
      expect(patch.udiseCode, '12345678901');
      expect(patch.name, isNull);
      expect(patch.shortName, isNull);
      expect(patch.managementType, isNull);
    });

    test('emptying an optional text field sends "" (clear)', () {
      final SchoolProfilePatch patch = profilePatch(
        original,
        edit(<String, String>{ProfileFields.shortName: ''}),
      )!;
      expect(patch.shortName, '');
    });

    test('the phone is compared and sent in E.164 form', () {
      final SchoolProfile withPhone = profileOf(
        profileJson(contactPhone: '+919876543210'),
      );
      expect(
        profilePatch(withPhone, <String, String>{
          ...profileFormValues(withPhone),
          ProfileFields.contactPhone: '9876543210',
        }),
        isNull,
      );
    });

    test('managementType and establishedYear cannot be cleared once set', () {
      final Map<String, String> errors = validateProfile(
        original,
        edit(<String, String>{
          ProfileFields.managementType: '',
          ProfileFields.establishedYear: '',
        }),
        currentYear: 2026,
      );
      expect(errors[ProfileFields.managementType], Strings.errCannotClear);
      expect(errors[ProfileFields.establishedYear], Strings.errCannotClear);
    });

    test('unset managementType and establishedYear may stay empty', () {
      final SchoolProfile bare = profileOf(profileJson());
      expect(
        validateProfile(bare, profileFormValues(bare), currentYear: 2026),
        isEmpty,
      );
    });

    test('invalid values are reported per field', () {
      final Map<String, String> errors = validateProfile(
        original,
        edit(<String, String>{
          ProfileFields.name: ' Padded',
          ProfileFields.contactPhone: '12345',
          ProfileFields.contactEmail: 'not-an-email',
          ProfileFields.website: 'example.invalid',
          ProfileFields.establishedYear: '2100',
        }),
        currentYear: 2026,
      );
      expect(errors.keys.toSet(), <String>{
        ProfileFields.name,
        ProfileFields.contactPhone,
        ProfileFields.contactEmail,
        ProfileFields.website,
        ProfileFields.establishedYear,
      });
    });
  });

  group('campus form', () {
    test('code is validated on create only', () {
      final Map<String, String> values = <String, String>{
        ...campusFormValues(null),
        CampusFields.name: 'North',
      };
      expect(
        validateCampus(values, creating: true)[CampusFields.code],
        Strings.errRequired,
      );
      expect(validateCampus(values, creating: false), isEmpty);
    });

    test('address rules use the request-body paths', () {
      final Map<String, String> errors = validateCampus(<String, String>{
        ...campusFormValues(campusOf(campusJson())),
        CampusFields.pinCode: '12',
        CampusFields.mapUrl: 'http://maps.example.invalid',
      }, creating: false);
      expect(errors.keys.toSet(), <String>{
        'address.pinCode',
        'address.mapUrl',
      });
    });

    test('isDefault is sent only when asked', () {
      final Map<String, String> values = <String, String>{
        ...campusFormValues(null),
        CampusFields.code: 'NORTH',
        CampusFields.name: 'North',
      };
      expect(campusCreate(values).isDefault, isNull);
      expect(campusCreate(values, isDefault: true).isDefault, isTrue);
    });

    test('an unchanged campus gives no patch', () {
      final Campus campus = campusOf(campusJson());
      expect(campusEditPatch(campus, campusFormValues(campus)), isNull);
    });

    test('actions follow the state rules', () {
      expect(campusActions(campusOf(campusJson())), <CampusAction>[
        CampusAction.edit,
      ]);
      expect(
        campusActions(campusOf(campusJson(id: 2, isDefault: false))),
        <CampusAction>[
          CampusAction.edit,
          CampusAction.makeDefault,
          CampusAction.deactivate,
        ],
      );
      expect(
        campusActions(
          campusOf(campusJson(id: 3, isDefault: false, status: 'INACTIVE')),
        ),
        <CampusAction>[CampusAction.edit, CampusAction.reactivate],
      );
    });

    group('campus state conflict message', () {
      final Campus main = campusOf(campusJson());
      final Campus annex = campusOf(campusJson(id: 11, isDefault: false));
      final Campus inactive = campusOf(
        campusJson(id: 12, isDefault: false, status: 'INACTIVE'),
      );

      String message(Campus campus, CampusPatch patch, List<Campus> all) =>
          campusStateConflictMessage(
            campus: campus,
            patch: patch,
            campuses: all,
          );

      test('deactivating the default campus', () {
        expect(
          message(main, statusPatch(main, CampusStatus.INACTIVE), <Campus>[
            main,
            annex,
          ]),
          Strings.errCampusDefaultDeactivate,
        );
      });

      test('deactivating the last active campus', () {
        expect(
          message(annex, statusPatch(annex, CampusStatus.INACTIVE), <Campus>[
            annex,
            inactive,
          ]),
          Strings.errCampusLastActive,
        );
      });

      test('making an inactive campus the default', () {
        expect(
          message(inactive, makeDefaultPatch(inactive), <Campus>[
            main,
            inactive,
          ]),
          Strings.errCampusInactiveDefault,
        );
      });

      test('un-setting the default', () {
        final CampusPatch unset = CampusPatch(
          (CampusPatchBuilder b) => b
            ..version = main.version
            ..isDefault = false,
        );
        expect(
          message(main, unset, <Campus>[main, annex]),
          Strings.errCampusUnsetDefault,
        );
      });

      test('anything else falls back to the campus string', () {
        expect(
          message(annex, statusPatch(annex, CampusStatus.INACTIVE), <Campus>[
            main,
            annex,
          ]),
          Strings.errCampusStateConflict,
        );
        expect(
          message(annex, makeDefaultPatch(annex), <Campus>[main, annex]),
          Strings.errCampusStateConflict,
        );
        expect(
          message(
            inactive,
            statusPatch(inactive, CampusStatus.ACTIVE),
            <Campus>[main, inactive],
          ),
          Strings.errCampusStateConflict,
        );
      });
    });
  });
}
