import 'package:flutter_test/flutter_test.dart';
import 'package:school_api_client/school_api_client.dart';
import 'package:school_platform/core/l10n/strings.dart';
import 'package:school_platform/features/platform_admin/domain/platform_school_form.dart';
import 'package:school_platform/shared/school_config/campus_form.dart';
import 'package:school_platform/shared/school_config/profile_form.dart';

import '../../support/platform_fixtures.dart';

void main() {
  group('new school', () {
    test('defaults CBSE and Asia/Kolkata; required fields and address', () {
      final Map<String, String> values = newSchoolFormValues();
      expect(values[ProfileFields.board], 'CBSE');
      expect(values[ProfileFields.timezone], 'Asia/Kolkata');

      final Map<String, String> errors = validateNewSchool(
        values,
        currentYear: 2026,
      );
      for (final String field in <String>[
        ProfileFields.name,
        ProfileFields.shortName,
        ProfileFields.contactPhone,
        CampusFields.line1,
        CampusFields.city,
        CampusFields.state,
        CampusFields.pinCode,
      ]) {
        expect(errors[field], Strings.errRequired, reason: field);
      }
      expect(errors.containsKey(ProfileFields.managementType), isFalse);
      expect(errors.containsKey(CampusFields.line2), isFalse);
    });

    test('field rules still apply', () {
      final Map<String, String> errors = validateNewSchool(<String, String>{
        ...newSchoolFormValues(),
        ProfileFields.name: 'A',
        ProfileFields.shortName: 'S' * 41,
        ProfileFields.contactPhone: '12345',
        CampusFields.line1: '1 Road',
        CampusFields.city: 'Mysuru',
        CampusFields.state: 'KA',
        CampusFields.pinCode: '060001',
      }, currentYear: 2026);
      expect(errors, <String, String>{
        ProfileFields.name: Strings.errNameLength,
        ProfileFields.shortName: Strings.errMaxLength(40),
        ProfileFields.contactPhone: Strings.errPhone,
        CampusFields.pinCode: Strings.errPinCode,
      });
    });
  });

  group('edit', () {
    final PlatformSchool school = platformSchoolOf(platformSchoolJson());

    test('form values include the default campus name and address', () {
      final Map<String, String> values = platformSchoolFormValues(school);
      expect(values[ProfileFields.name], 'Synthetic Public School');
      expect(values[PlatformSchoolFields.campusName], 'Main campus');
      expect(values[CampusFields.city], 'Bengaluru');
    });

    test('nothing changed -> no patches; profile and campus diff apart', () {
      final Map<String, String> same = platformSchoolFormValues(school);
      expect(platformProfilePatch(school, same), isNull);
      expect(platformCampusPatch(school, same), isNull);

      final Map<String, String> campusOnly = <String, String>{
        ...same,
        CampusFields.city: 'Mysuru',
      };
      expect(platformProfilePatch(school, campusOnly), isNull);
      expect(platformCampusPatch(school, campusOnly)?.address?.city, 'Mysuru');
    });

    test('an emptied campus name is an error on the campus name field', () {
      final Map<String, String> errors = validateSchoolEdit(
        school,
        <String, String>{
          ...platformSchoolFormValues(school),
          PlatformSchoolFields.campusName: '',
        },
        currentYear: 2026,
      );
      expect(errors, <String, String>{
        PlatformSchoolFields.campusName: Strings.errRequired,
      });
    });

    test('no default campus: campus fields are not checked or sent', () {
      final PlatformSchool bare = platformSchoolOf(
        platformSchoolJson(campus: null),
      );
      final Map<String, String> values = platformSchoolFormValues(bare);
      expect(values[PlatformSchoolFields.campusName], '');
      expect(validateSchoolEdit(bare, values, currentYear: 2026), isEmpty);
      expect(
        platformCampusPatch(bare, <String, String>{
          ...values,
          CampusFields.city: 'Mysuru',
        }),
        isNull,
      );
    });

    test('campus server error "name" moves to the campus name field', () {
      expect(
        campusFieldErrorsForSchoolForm(<String, String>{
          'name': 'too long',
          'address.pinCode': 'bad',
        }),
        <String, String>{
          PlatformSchoolFields.campusName: 'too long',
          'address.pinCode': 'bad',
        },
      );
    });
  });

  group('status', () {
    test('reason: optional, not only spaces, at most 500', () {
      expect(validateStatusReason(''), isNull);
      expect(validateStatusReason('Unpaid invoice'), isNull);
      expect(validateStatusReason('   '), Strings.errBlank);
      expect(validateStatusReason('x' * 501), Strings.errMaxLength(500));
    });

    test('actions follow the status; CLOSED has no status action', () {
      List<PlatformSchoolAction> of(String status) => platformSchoolActions(
        platformSchoolOf(platformSchoolJson(status: status)),
      );
      expect(of('ACTIVE'), <PlatformSchoolAction>[
        PlatformSchoolAction.edit,
        PlatformSchoolAction.suspend,
      ]);
      expect(of('SUSPENDED'), <PlatformSchoolAction>[
        PlatformSchoolAction.edit,
        PlatformSchoolAction.reactivate,
      ]);
      expect(of('CLOSED'), <PlatformSchoolAction>[PlatformSchoolAction.edit]);
    });
  });
}
