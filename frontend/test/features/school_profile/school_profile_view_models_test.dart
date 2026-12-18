import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:school_api_client/school_api_client.dart';
import 'package:school_platform/core/auth/auth_controller.dart';
import 'package:school_platform/core/errors/api_failure.dart';
import 'package:school_platform/core/l10n/strings.dart';
import 'package:school_platform/core/tenancy/active_school_controller.dart';
import 'package:school_platform/core/tenancy/current_user_repository.dart';
import 'package:school_platform/features/school_profile/data/school_profile_repository.dart';
import 'package:school_platform/shared/school_config/campus_form.dart';
import 'package:school_platform/shared/school_config/profile_form.dart';
import 'package:school_platform/features/school_profile/presentation/view_models/campus_edit_view_model.dart';
import 'package:school_platform/features/school_profile/presentation/view_models/profile_edit_view_model.dart';
import 'package:school_platform/features/school_profile/presentation/view_models/school_code_view_model.dart';
import 'package:school_platform/features/school_profile/presentation/view_models/school_profile_view_model.dart';

import 'package:school_platform/shared/forms/current_year.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/school_fixtures.dart';
import '../../support/test_container.dart';

Future<CurrentUser> loadMe(ProviderContainer c) =>
    c.read(currentUserProvider(c.read(sessionKeyProvider)!).future);

void main() {
  late FakeSchoolProfileRepository repo;
  late TestHarness harness;
  late ProviderContainer c;
  late List<String> roles;

  int meCalls() => harness.adapter.requestsTo('/me').length;

  Future<void> start({
    List<String> withRoles = const <String>['SCHOOL_ADMIN'],
  }) async {
    roles = withRoles;
    repo = FakeSchoolProfileRepository(
      profile: profileOf(profileJson(managementType: 'PRIVATE_UNAIDED')),
      campuses: <Campus>[
        campusOf(campusJson()),
        campusOf(campusJson(id: 11, code: 'ANNEX', isDefault: false)),
      ],
    );
    harness = TestHarness(
      adapter: FakeHttpAdapter(
        <CannedResponse>[],
        handler: (RequestOptions r) async => CannedResponse(
          200,
          currentUserJson(
            memberships: <Map<String, Object?>>[
              membershipJson(1, 'Synthetic Public School', roles),
            ],
          ),
        ),
      ),
    );
    c = ProviderContainer(
      retry: (_, _) => null,
      overrides: <Override>[
        ...harness.overrides,
        schoolProfileRepositoryProvider.overrideWithValue(repo),
        currentYearProvider.overrideWithValue(2026),
      ],
    );
    addTearDown(c.dispose);
    await signInNow(c);
    c.listen<int?>(activeSchoolControllerProvider, (_, _) {});
    await loadMe(c);
    c.listen(schoolProfileControllerProvider, (_, _) {});
    c.listen(campusListControllerProvider, (_, _) {});
  }

  group('screen data', () {
    test('loads the profile and the campuses of the active school', () async {
      await start();
      expect(c.read(activeSchoolControllerProvider), 1);
      final SchoolProfile profile = await c.read(
        schoolProfileControllerProvider.future,
      );
      final List<Campus> campuses = await c.read(
        campusListControllerProvider.future,
      );
      expect(profile.name, 'Synthetic Public School');
      expect(campuses.map((Campus x) => x.code), <String>['MAIN', 'ANNEX']);
    });

    test('a load error is kept in the state; reload retries', () async {
      await start();
      repo.loadFailure = const ApiFailure(ApiFailureKind.network);
      c.invalidate(schoolProfileControllerProvider);
      await expectLater(
        c.read(schoolProfileControllerProvider.future),
        throwsA(isA<ApiFailure>()),
      );
      expect(c.read(schoolProfileControllerProvider).hasError, isTrue);

      await c.read(schoolProfileControllerProvider.notifier).reload();
      expect(c.read(schoolProfileControllerProvider).value?.name, isNotNull);
    });

    test(
      'edit controls only for School Admin and Principal (UX map)',
      () async {
        for (final (List<String>, bool) row in <(List<String>, bool)>[
          (<String>['SCHOOL_ADMIN'], true),
          (<String>['PRINCIPAL'], true),
          (<String>['TEACHER'], false),
          (<String>['NON_TEACHING_STAFF'], false),
          (<String>['PARENT'], false),
        ]) {
          await start(withRoles: row.$1);
          expect(
            c.read(canEditSchoolProfileProvider),
            row.$2,
            reason: '${row.$1}',
          );
        }
      },
    );
  });

  group('edit profile', () {
    late SchoolProfile original;
    late ProviderSubscription<ProfileEditState> sub;

    Future<void> open() async {
      await start();
      original = await c.read(schoolProfileControllerProvider.future);
      sub = c.listen(profileEditViewModelProvider(original), (_, _) {});
    }

    ProfileEditState state() => sub.read();
    ProfileEditViewModel vm() =>
        c.read(profileEditViewModelProvider(original).notifier);

    test('save is disabled until something changes', () async {
      await open();
      expect(state().canSave, isFalse);
      vm().change(ProfileFields.affiliationNumber, 'AFF-1');
      expect(state().canSave, isTrue);
      vm().change(ProfileFields.affiliationNumber, '');
      expect(state().canSave, isFalse);
    });

    test('save sends only the changed fields with the version; the screen '
        'shows the result', () async {
      await open();
      vm().change(ProfileFields.affiliationNumber, 'AFF-1');
      await vm().save();

      final SchoolProfilePatch sent = repo.profilePatches.single;
      expect(sent.version, 3);
      expect(sent.affiliationNumber, 'AFF-1');
      expect(sent.name, isNull);
      expect(state().form.done, isTrue);
      expect(c.read(schoolProfileControllerProvider).value?.version, 4);
    });

    test('a rename refreshes /me (switcher shows the new name)', () async {
      await open();
      final int before = meCalls();
      vm().change(ProfileFields.name, 'Renamed Synthetic School');
      await vm().save();
      await loadMe(c);
      expect(meCalls(), before + 1);
      expect(c.read(activeSchoolControllerProvider), 1);
    });

    test('a save without a rename does not refresh /me', () async {
      await open();
      final int before = meCalls();
      vm().change(ProfileFields.mediumOfInstruction, 'English');
      await vm().save();
      expect(meCalls(), before);
    });

    test('client errors block the request', () async {
      await open();
      vm().change(ProfileFields.name, 'Padded ');
      vm().change(ProfileFields.managementType, '');
      await vm().save();
      expect(repo.profilePatches, isEmpty);
      expect(state().form.errorFor(ProfileFields.name), Strings.errEdgeSpaces);
      expect(
        state().form.errorFor(ProfileFields.managementType),
        Strings.errCannotClear,
      );
      // After the first attempt the rules follow each change.
      vm().change(ProfileFields.name, 'Fixed Name');
      expect(state().form.errorFor(ProfileFields.name), isNull);
    });

    test('VERSION_CONFLICT: message and reload; reload restarts from the '
        'latest version', () async {
      await open();
      repo.writeFailure = const ApiFailure(
        ApiFailureKind.versionConflict,
        code: 'VERSION_CONFLICT',
      );
      vm().change(ProfileFields.shortName, 'New');
      await vm().save();
      expect(state().form.formMessage, Strings.errVersionConflict);
      expect(state().form.offerReload, isTrue);
      expect(state().form.done, isFalse);

      repo.profile = profileOf(
        profileJson(version: 9, name: 'Changed Elsewhere'),
      );
      await vm().reload();
      expect(state().original.version, 9);
      expect(state().form.value(ProfileFields.name), 'Changed Elsewhere');
      expect(state().form.formMessage, isNull);
      expect(state().canSave, isFalse);
      expect(c.read(schoolProfileControllerProvider).value?.version, 9);
    });

    test('VALIDATION_FAILED field errors land on their fields and clear on '
        'edit', () async {
      await open();
      repo.writeFailure = const ApiFailure(
        ApiFailureKind.validation,
        fieldErrors: <String, String>{
          'udiseCode': 'UDISE code is not valid',
          'status': 'read-only',
        },
      );
      vm().change(ProfileFields.udiseCode, '12345678901');
      await vm().save();
      expect(
        state().form.errorFor(ProfileFields.udiseCode),
        'UDISE code is not valid',
      );
      expect(state().form.serverErrors.containsKey('status'), isFalse);
      expect(state().form.formMessage, Strings.errValidation);
      vm().change(ProfileFields.udiseCode, '12345678902');
      expect(state().form.errorFor(ProfileFields.udiseCode), isNull);
    });

    test('PERMISSION_DENIED shows the permission message', () async {
      await open();
      repo.writeFailure = const ApiFailure(ApiFailureKind.permissionDenied);
      vm().change(ProfileFields.shortName, 'New');
      await vm().save();
      expect(state().form.formMessage, Strings.errPermissionDenied);
      expect(state().form.offerReload, isFalse);
    });
  });

  group('campuses', () {
    test('make default sends the version and reloads the list', () async {
      await start();
      final List<Campus> before = await c.read(
        campusListControllerProvider.future,
      );
      final int lists = repo.lists;
      c.listen(campusActionsControllerProvider, (_, _) {});
      await c
          .read(campusActionsControllerProvider.notifier)
          .makeDefault(before[1]);

      expect(repo.campusPatches.single.$1, 11);
      expect(repo.campusPatches.single.$2.isDefault, isTrue);
      expect(repo.campusPatches.single.$2.version, 1);
      expect(repo.lists, lists + 1);
      expect(c.read(campusActionsControllerProvider).busy, isFalse);
    });

    const String serverDetail = 'SERVER DETAIL: rule R-7 violated';
    const ApiFailure campusConflict = ApiFailure(
      ApiFailureKind.stateConflict,
      code: 'CAMPUS_STATE_CONFLICT',
      detail: serverDetail,
    );

    test('CAMPUS_STATE_CONFLICT on an action shows a client string', () async {
      await start();
      final List<Campus> list = await c.read(
        campusListControllerProvider.future,
      );
      c.listen(campusActionsControllerProvider, (_, _) {});
      repo.writeFailure = campusConflict;
      await c
          .read(campusActionsControllerProvider.notifier)
          .deactivate(list[1]);
      final CampusActionState s = c.read(campusActionsControllerProvider);
      expect(s.failure?.kind, ApiFailureKind.stateConflict);
      expect(s.message, Strings.errCampusStateConflict);
      expect(s.message, isNot(contains('SERVER DETAIL')));
      expect(s.offerReload, isFalse);
    });

    test(
      'CAMPUS_STATE_CONFLICT uses the campus state the client knows',
      () async {
        await start();
        // The client's (stale) list: MAIN is inactive, ANNEX the only active.
        repo.campuses = <Campus>[
          campusOf(campusJson(isDefault: false, status: 'INACTIVE')),
          campusOf(campusJson(id: 11, code: 'ANNEX', isDefault: false)),
        ];
        c.listen(campusListControllerProvider, (_, _) {});
        await c.read(campusListControllerProvider.notifier).reload();
        final List<Campus> list = await c.read(
          campusListControllerProvider.future,
        );
        c.listen(campusActionsControllerProvider, (_, _) {});
        final CampusActionsController actions = c.read(
          campusActionsControllerProvider.notifier,
        );
        repo.writeFailure = campusConflict;

        await actions.deactivate(list[1]);
        expect(
          c.read(campusActionsControllerProvider).message,
          Strings.errCampusLastActive,
        );

        actions.dismiss();
        repo.writeFailure = campusConflict;
        await actions.makeDefault(list[0]);
        expect(
          c.read(campusActionsControllerProvider).message,
          Strings.errCampusInactiveDefault,
        );
      },
    );

    test(
      'CAMPUS_STATE_CONFLICT on the edit form shows a client string',
      () async {
        await start();
        final List<Campus> list = await c.read(
          campusListControllerProvider.future,
        );
        final ProviderSubscription<CampusEditState> sub = c.listen(
          campusEditViewModelProvider(list[1]),
          (_, _) {},
        );
        final CampusEditViewModel vm = c.read(
          campusEditViewModelProvider(list[1]).notifier,
        );
        repo.writeFailure = campusConflict;
        vm.change(CampusFields.name, 'Annex Renamed');
        await vm.save();
        expect(sub.read().form.formMessage, Strings.errCampusStateConflict);
        expect(sub.read().form.formMessage, isNot(contains('SERVER DETAIL')));

        // A new failure drops the campus message.
        repo.writeFailure = const ApiFailure(ApiFailureKind.versionConflict);
        vm.change(CampusFields.name, 'Annex Renamed Again');
        await vm.save();
        expect(sub.read().form.formMessage, Strings.errVersionConflict);
      },
    );

    test('add campus: DUPLICATE_CODE lands on the code field', () async {
      await start();
      final ProviderSubscription<CampusEditState> sub = c.listen(
        campusEditViewModelProvider(null),
        (_, _) {},
      );
      final CampusEditViewModel vm = c.read(
        campusEditViewModelProvider(null).notifier,
      );
      repo.writeFailure = const ApiFailure(
        ApiFailureKind.duplicateCode,
        fieldErrors: <String, String>{'code': 'already used'},
      );
      vm
        ..change(CampusFields.code, 'MAIN')
        ..change(CampusFields.name, 'Main again');
      await vm.save();

      expect(repo.creates.single.code, 'MAIN');
      expect(
        sub.read().form.errorFor(CampusFields.code),
        Strings.errDuplicateCode,
      );
      expect(sub.read().form.done, isFalse);

      vm.change(CampusFields.code, 'NORTH');
      expect(sub.read().form.errorFor(CampusFields.code), isNull);
      await vm.save();
      expect(sub.read().form.done, isTrue);
      expect(
        (await c.read(
          campusListControllerProvider.future,
        )).map((Campus x) => x.code),
        contains('NORTH'),
      );
    });

    test(
      'edit campus: VERSION_CONFLICT then reload takes the latest copy',
      () async {
        await start();
        final Campus annex = (await c.read(
          campusListControllerProvider.future,
        ))[1];
        final ProviderSubscription<CampusEditState> sub = c.listen(
          campusEditViewModelProvider(annex),
          (_, _) {},
        );
        final CampusEditViewModel vm = c.read(
          campusEditViewModelProvider(annex).notifier,
        );
        expect(sub.read().codeEditable, isFalse);
        repo.writeFailure = const ApiFailure(ApiFailureKind.versionConflict);
        vm.change(CampusFields.name, 'Annex Renamed');
        await vm.save();
        expect(sub.read().form.formMessage, Strings.errVersionConflict);

        repo.campuses = <Campus>[
          repo.campuses[0],
          annex.rebuild((CampusBuilder b) => b..version = 7),
        ];
        await vm.reload();
        expect(sub.read().original?.version, 7);
        expect(sub.read().form.failure, isNull);
      },
    );
  });

  group('set school code (M2-01b)', () {
    late SchoolProfile original;
    late ProviderSubscription<SchoolCodeState> sub;

    Future<void> open() async {
      await start(withRoles: const <String>['PRINCIPAL']);
      original = await c.read(schoolProfileControllerProvider.future);
      sub = c.listen(schoolCodeViewModelProvider(original), (_, _) {});
    }

    SchoolCodeState state() => sub.read();
    SchoolCodeViewModel vm() =>
        c.read(schoolCodeViewModelProvider(original).notifier);
    SchoolProfile shown() => c.read(schoolProfileControllerProvider).value!;

    SchoolProfile finalizedProfile({int version = 4}) => profileOf(
      profileJson(
        code: 'OTHER-1',
        codeFinalizedAt: '2026-12-17T12:00:00Z',
        version: version,
      ),
    );

    Future<void> confirmCode(String code) async {
      vm().change(code);
      vm().review();
      expect(state().step, SchoolCodeStep.confirm);
      await vm().confirm();
    }

    test('only PRINCIPAL is shown the action (UX only)', () async {
      await start(withRoles: const <String>['PRINCIPAL']);
      expect(c.read(canFinalizeSchoolCodeProvider), isTrue);
    });

    for (final String role in <String>[
      'SCHOOL_ADMIN',
      'TEACHER',
      'NON_TEACHING_STAFF',
      'STUDENT',
      'PARENT',
    ]) {
      test('$role is not shown the action', () async {
        await start(withRoles: <String>[role]);
        expect(c.read(canFinalizeSchoolCodeProvider), isFalse);
      });
    }

    test('invalid codes stay on the field and send nothing', () async {
      await open();
      expect(state().canReview, isFalse);
      for (final (String code, String error) in <(String, String)>[
        ('TMP-ABCD', Strings.errSchoolCodeTemporary),
        ('ADMIN', Strings.errSchoolCodeReserved),
        ('abcd', Strings.errSchoolCodeFormat),
        ('1234', Strings.errSchoolCodeLetter),
      ]) {
        vm().change(code);
        vm().review();
        expect(state().step, SchoolCodeStep.entry, reason: code);
        expect(state().codeError, error, reason: code);
      }
      await vm().confirm();
      expect(repo.finalizations, isEmpty);
    });

    test('confirm is required: review alone sends nothing; back keeps the '
        'code', () async {
      await open();
      vm().change('SPS-BLR');
      vm().review();
      expect(state().step, SchoolCodeStep.confirm);
      vm().back();
      expect(state().step, SchoolCodeStep.entry);
      expect(state().code, 'SPS-BLR');
      expect(repo.finalizations, isEmpty);
    });

    test('success: the code and version are sent once; the screen shows '
        'the permanent code', () async {
      await open();
      await confirmCode('SPS-BLR');
      expect(repo.finalizations, <(String, int)>[('SPS-BLR', 3)]);
      expect(state().form.done, isTrue);
      expect(shown().code, 'SPS-BLR');
      expect(shown().codeFinalizedAt, isNotNull);
    });

    test('a second confirm while saving is ignored', () async {
      await open();
      repo.writeGate = Completer<void>();
      vm().change('SPS-BLR');
      vm().review();
      final Future<void> first = vm().confirm();
      expect(state().form.saving, isTrue);
      expect(state().canConfirm, isFalse);
      await vm().confirm();
      repo.writeGate!.complete();
      await first;
      expect(repo.finalizations, hasLength(1));
    });

    test('DUPLICATE_CODE: back to the field with the client string', () async {
      await open();
      repo.finalizeFailures.add(
        const ApiFailure(
          ApiFailureKind.duplicateCode,
          code: 'DUPLICATE_CODE',
          fieldErrors: <String, String>{'code': 'server text'},
        ),
      );
      await confirmCode('SPS-BLR');
      expect(state().step, SchoolCodeStep.entry);
      expect(state().codeError, Strings.errSchoolCodeUsed);
      expect(state().message, isNull);
      expect(state().form.saving, isFalse);
      vm().change('SPS-BLR2');
      expect(state().codeError, isNull);
    });

    test(
      'server VALIDATION_FAILED: back to the field with its error',
      () async {
        await open();
        repo.finalizeFailures.add(
          const ApiFailure(
            ApiFailureKind.validation,
            code: 'VALIDATION_FAILED',
            fieldErrors: <String, String>{'code': 'Not allowed.'},
          ),
        );
        await confirmCode('SPS-BLR');
        expect(state().step, SchoolCodeStep.entry);
        expect(state().codeError, 'Not allowed.');
      },
    );

    test('SCHOOL_CODE_STATE_CONFLICT: reload, already-set message, nothing '
        'more can be sent', () async {
      await open();
      repo.finalizeFailures.add(
        const ApiFailure(
          ApiFailureKind.stateConflict,
          code: 'SCHOOL_CODE_STATE_CONFLICT',
        ),
      );
      repo.profile = finalizedProfile();
      await confirmCode('SPS-BLR');
      expect(state().alreadySet, isTrue);
      expect(state().message, Strings.errSchoolCodeAlreadySet);
      expect(state().canConfirm, isFalse);
      expect(state().canReview, isFalse);
      expect(shown().codeFinalizedAt, isNotNull);
      await vm().confirm();
      expect(repo.finalizations, hasLength(1));
    });

    test('VERSION_CONFLICT: reload, back to the confirmation with the same '
        'code and the new version; never resent automatically', () async {
      await open();
      repo.finalizeFailures.add(
        const ApiFailure(ApiFailureKind.versionConflict),
      );
      // Someone edited the profile meanwhile.
      repo.profile = profileOf(profileJson(version: 5));
      final int loads = repo.loads;
      await confirmCode('SPS-BLR');

      expect(repo.loads, loads + 1);
      expect(repo.finalizations, <(String, int)>[('SPS-BLR', 3)]);
      expect(state().step, SchoolCodeStep.confirm);
      expect(state().code, 'SPS-BLR');
      expect(state().original.version, 5);
      expect(state().message, Strings.errSchoolCodeDetailsChanged);
      expect(state().offerReload, isFalse);
      expect(state().form.saving, isFalse);
      expect(state().form.done, isFalse);
      expect(state().canConfirm, isTrue);

      // Only a new confirmation sends it, with the new version.
      await vm().confirm();
      expect(repo.finalizations, <(String, int)>[
        ('SPS-BLR', 3),
        ('SPS-BLR', 5),
      ]);
      expect(state().form.done, isTrue);
      expect(shown().code, 'SPS-BLR');
    });

    test('VERSION_CONFLICT with a failed reload: the conflict message and '
        'Reload are offered', () async {
      await open();
      repo
        ..finalizeFailures.add(const ApiFailure(ApiFailureKind.versionConflict))
        ..loadFailure = const ApiFailure(ApiFailureKind.network);
      await confirmCode('SPS-BLR');
      expect(repo.finalizations, hasLength(1));
      expect(state().message, Strings.errVersionConflict);
      expect(state().offerReload, isTrue);
      await vm().reload();
      expect(state().message, isNull);
      expect(state().form.saving, isFalse);
    });

    test('VERSION_CONFLICT after someone set the code: no retry, '
        'already set', () async {
      await open();
      repo.finalizeFailures.add(
        const ApiFailure(ApiFailureKind.versionConflict),
      );
      repo.profile = finalizedProfile();
      await confirmCode('SPS-BLR');
      expect(repo.finalizations, hasLength(1));
      expect(state().alreadySet, isTrue);
    });

    test('PERMISSION_DENIED and network failures keep the confirmation with '
        'a fixed message', () async {
      await open();
      repo.finalizeFailures.add(
        const ApiFailure(
          ApiFailureKind.permissionDenied,
          detail: 'SERVER DETAIL',
        ),
      );
      await confirmCode('SPS-BLR');
      expect(state().step, SchoolCodeStep.confirm);
      expect(state().message, Strings.errPermissionDenied);
      expect(state().form.saving, isFalse);

      repo.finalizeFailures.add(const ApiFailure(ApiFailureKind.network));
      await vm().confirm();
      expect(state().message, Strings.errNetwork);
      // Retrying works once the connection is back.
      await vm().confirm();
      expect(state().form.done, isTrue);
    });

    test(
      'the profile shown elsewhere is untouched by a failed attempt',
      () async {
        await open();
        repo.finalizeFailures.add(const ApiFailure(ApiFailureKind.network));
        await confirmCode('SPS-BLR');
        expect(shown().code, 'SPS-001');
        expect(shown().codeFinalizedAt, isNull);
      },
    );
  });
}
