import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:school_api_client/school_api_client.dart';
import 'package:school_platform/core/errors/api_failure.dart';
import 'package:school_platform/core/l10n/strings.dart';
import 'package:school_platform/features/platform_admin/data/platform_school_repository.dart';
import 'package:school_platform/features/platform_admin/domain/platform_school_form.dart';
import 'package:school_platform/features/platform_admin/presentation/view_models/platform_school_edit_view_model.dart';
import 'package:school_platform/features/platform_admin/presentation/view_models/platform_school_list_view_model.dart';
import 'package:school_platform/shared/forms/current_year.dart';
import 'package:school_platform/shared/school_config/campus_form.dart';
import 'package:school_platform/shared/school_config/profile_form.dart';

import '../../support/platform_fixtures.dart';

void main() {
  late FakePlatformSchoolRepository repo;
  late ProviderContainer c;

  setUp(() {
    repo = FakePlatformSchoolRepository();
    c = ProviderContainer(
      retry: (_, _) => null,
      overrides: [
        platformSchoolRepositoryProvider.overrideWithValue(repo),
        currentYearProvider.overrideWithValue(2026),
      ],
    );
    addTearDown(c.dispose);
    c.listen(platformSchoolListControllerProvider, (_, _) {});
  });

  Future<PlatformSchoolPage> list() =>
      c.read(platformSchoolListControllerProvider.future);

  group('list', () {
    test('loads the first page', () async {
      final PlatformSchoolPage page = await list();
      expect(page.items.map((PlatformSchool s) => s.profile.name), <String>[
        'Synthetic Public School',
        'Synthetic Senior School',
      ]);
      expect(repo.listedPages, <int>[0]);
    });

    test('an error is kept in the state; reload retries', () async {
      await list();
      repo.listFailure = const ApiFailure(ApiFailureKind.network);
      await c.read(platformSchoolListControllerProvider.notifier).reload();
      expect(c.read(platformSchoolListControllerProvider).hasError, isTrue);
      await c.read(platformSchoolListControllerProvider.notifier).reload();
      expect(c.read(platformSchoolListControllerProvider).hasError, isFalse);
    });

    test('goToPage reads that server page', () async {
      repo.totalPages = 3;
      await list();
      await c.read(platformSchoolListControllerProvider.notifier).goToPage(2);
      expect(repo.listedPages.last, 2);
      expect((await list()).page.page, 2);
    });
  });

  group('status', () {
    late PlatformStatusController status;

    setUp(() {
      c.listen(platformStatusControllerProvider, (_, _) {});
      status = c.read(platformStatusControllerProvider.notifier);
    });

    test(
      'suspend sends status, version and reason; the list reloads',
      () async {
        final PlatformSchool school = (await list()).items.first;
        final int lists = repo.listedPages.length;

        await status.suspend(school, reason: 'Unpaid invoice');

        final (int id, PlatformSchoolPatch patch) = repo.patches.single;
        expect(id, 1);
        expect(patch.status, SchoolStatus.SUSPENDED);
        expect(patch.statusReason, 'Unpaid invoice');
        expect(patch.version, 3);
        expect(patch.name, isNull);
        expect(repo.listedPages.length, lists + 1);
        expect(
          c.read(platformStatusControllerProvider).done,
          SchoolStatus.SUSPENDED,
        );
        expect(
          (await list()).items.first.profile.status,
          SchoolStatus.SUSPENDED,
        );
      },
    );

    test('reactivate without a reason sends none', () async {
      final PlatformSchool suspended = (await list()).items[1];
      await status.reactivate(suspended);
      expect(repo.patches.single.$2.status, SchoolStatus.ACTIVE);
      expect(repo.patches.single.$2.statusReason, isNull);
    });

    test('a whitespace-only reason is never sent', () async {
      final PlatformSchool school = (await list()).items.first;
      await status.suspend(school, reason: '   ');
      expect(repo.patches, isEmpty);
    });

    test('VERSION_CONFLICT offers a list reload', () async {
      final PlatformSchool school = (await list()).items.first;
      repo.writeFailure = const ApiFailure(ApiFailureKind.versionConflict);
      await status.suspend(school);
      final PlatformStatusState s = c.read(platformStatusControllerProvider);
      expect(s.message, Strings.errVersionConflict);
      expect(s.offerReload, isTrue);

      final int lists = repo.listedPages.length;
      await status.reloadList();
      expect(repo.listedPages.length, lists + 1);
      expect(c.read(platformStatusControllerProvider).failure, isNull);
    });

    test(
      'SCHOOL_STATE_CONFLICT shows a client string, never the detail',
      () async {
        final PlatformSchool school = (await list()).items.first;
        repo.writeFailure = const ApiFailure(
          ApiFailureKind.stateConflict,
          code: 'SCHOOL_STATE_CONFLICT',
          detail: 'SERVER DETAIL: school 1 is CLOSED',
        );
        await status.suspend(school);
        final PlatformStatusState s = c.read(platformStatusControllerProvider);
        expect(s.message, Strings.errSchoolStateConflict);
        expect(s.offerReload, isFalse);
      },
    );

    test('one action at a time', () async {
      final List<PlatformSchool> schools = (await list()).items.toList();
      repo.writeGate = Completer<void>();
      final Future<void> first = status.suspend(schools[0]);
      expect(c.read(platformStatusControllerProvider).busySchoolId, 1);
      await status.reactivate(schools[1]);
      repo.writeGate!.complete();
      await first;
      expect(repo.patches, hasLength(1));
    });
  });

  group('add school', () {
    late ProviderSubscription<PlatformSchoolEditState> sub;
    PlatformSchoolEditState state() => sub.read();
    PlatformSchoolEditViewModel vm() =>
        c.read(platformSchoolEditViewModelProvider(null).notifier);

    setUp(() {
      sub = c.listen(platformSchoolEditViewModelProvider(null), (_, _) {});
    });

    void fill() => vm()
      ..change(ProfileFields.name, 'New Synthetic School')
      ..change(ProfileFields.shortName, 'NSS')
      ..change(ProfileFields.contactPhone, '9876543210')
      ..change(CampusFields.line1, '1 Synthetic Road')
      ..change(CampusFields.city, 'Mysuru')
      ..change(CampusFields.state, 'KA')
      ..change(CampusFields.pinCode, '570001');

    test('Save is disabled until something is typed', () {
      expect(state().creating, isTrue);
      expect(state().canSave, isFalse);
      vm().change(ProfileFields.name, 'X');
      expect(state().canSave, isTrue);
    });

    test('client errors block the request', () async {
      vm().change(ProfileFields.name, 'New Synthetic School');
      await vm().save();
      expect(repo.creates, isEmpty);
      expect(
        state().form.errorFor(ProfileFields.shortName),
        Strings.errRequired,
      );
      expect(state().form.errorFor(CampusFields.pinCode), Strings.errRequired);
    });

    test('creates the school and reloads the list; Save is disabled while '
        'saving', () async {
      await list();
      fill();
      repo.writeGate = Completer<void>();
      final Future<void> saving = vm().save();
      expect(state().form.saving, isTrue);
      expect(state().canSave, isFalse);
      await vm().save(); // ignored while saving
      repo.writeGate!.complete();
      await saving;

      expect(repo.creates, hasLength(1));
      expect(repo.creates.single.contactPhone, '+919876543210');
      expect(repo.creates.single.address.pinCode, '570001');
      expect(state().form.done, isTrue);
      expect(
        (await list()).items.map((PlatformSchool s) => s.profile.name),
        contains('New Synthetic School'),
      );
    });

    test('VALIDATION_FAILED errors land on address fields', () async {
      fill();
      repo.writeFailure = const ApiFailure(
        ApiFailureKind.validation,
        fieldErrors: <String, String>{'address.pinCode': 'not a PIN'},
      );
      await vm().save();
      expect(state().form.errorFor(CampusFields.pinCode), 'not a PIN');
      expect(state().form.formMessage, Strings.errValidation);
      expect(state().form.done, isFalse);
    });

    test('DUPLICATE_CODE (temporary code race) asks to try again', () async {
      fill();
      repo.writeFailure = const ApiFailure(
        ApiFailureKind.duplicateCode,
        fieldErrors: <String, String>{'code': 'taken'},
      );
      await vm().save();
      expect(state().form.formMessage, Strings.errSchoolCodeTaken);
      expect(state().form.offerReload, isFalse);
      await vm().save();
      expect(repo.creates, hasLength(2));
      expect(state().form.done, isTrue);
    });

    test('PERMISSION_DENIED shows the permission message', () async {
      fill();
      repo.writeFailure = const ApiFailure(ApiFailureKind.permissionDenied);
      await vm().save();
      expect(state().form.formMessage, Strings.errPermissionDenied);
    });
  });

  group('edit school', () {
    late PlatformSchool school;
    late ProviderSubscription<PlatformSchoolEditState> sub;
    PlatformSchoolEditState state() => sub.read();
    PlatformSchoolEditViewModel vm() =>
        c.read(platformSchoolEditViewModelProvider(school).notifier);

    Future<void> open([int index = 0]) async {
      school = (await list()).items[index];
      sub = c.listen(platformSchoolEditViewModelProvider(school), (_, _) {});
    }

    test('only the profile request when only profile fields change', () async {
      await open();
      expect(state().canSave, isFalse);
      vm().change(ProfileFields.name, 'Renamed Synthetic School');
      expect(state().canSave, isTrue);
      await vm().save();
      expect(repo.patches.single.$2.name, 'Renamed Synthetic School');
      expect(repo.patches.single.$2.version, 3);
      expect(repo.campusPatches, isEmpty);
      expect(state().form.done, isTrue);
    });

    test('only the campus request when only campus fields change', () async {
      await open();
      vm().change(PlatformSchoolFields.campusName, 'City campus');
      await vm().save();
      expect(repo.patches, isEmpty);
      expect(repo.campusPatches.single.$2.name, 'City campus');
      expect(repo.campusPatches.single.$2.version, 1);
    });

    test('both changed: profile first, then campus; a campus failure keeps '
        'the saved profile so a retry sends the campus only', () async {
      await open();
      vm()
        ..change(ProfileFields.shortName, 'RSS')
        ..change(CampusFields.city, 'Mysuru');
      repo.campusFailure = const ApiFailure(
        ApiFailureKind.validation,
        fieldErrors: <String, String>{'name': 'campus name refused'},
      );
      await vm().save();
      expect(repo.writeOrder, <String>['school', 'campus']);
      expect(state().original?.profile.version, 4);
      expect(state().form.done, isFalse);
      expect(
        state().form.errorFor(PlatformSchoolFields.campusName),
        'campus name refused',
      );
      expect(state().form.errorFor(ProfileFields.name), isNull);

      await vm().save();
      expect(repo.patches, hasLength(1));
      expect(repo.campusPatches, hasLength(2));
      expect(state().form.done, isTrue);
    });

    test('profile saved, campus failed, dialog cancelled: the list is '
        'reloaded so a following suspend sends the new version', () async {
      await open();
      vm()
        ..change(ProfileFields.name, 'Renamed Synthetic School')
        ..change(CampusFields.city, 'Mysuru');
      repo.campusFailure = const ApiFailure(ApiFailureKind.validation);
      final int lists = repo.listedPages.length;
      await vm().save();
      expect(state().form.done, isFalse);
      expect(repo.listedPages.length, lists + 1);

      // Cancel: the dialog closes and the edit view model is disposed.
      sub.close();
      final PlatformSchool listed = (await list()).items.first;
      expect(listed.profile.name, 'Renamed Synthetic School');
      expect(listed.profile.version, 4);

      c.listen(platformStatusControllerProvider, (_, _) {});
      await c
          .read(platformStatusControllerProvider.notifier)
          .suspend(listed, reason: 'Unpaid invoice');
      expect(repo.patches.last.$2.version, 4);
      expect(
        c.read(platformStatusControllerProvider).done,
        SchoolStatus.SUSPENDED,
      );
    });

    test('VERSION_CONFLICT: message, then reload restarts from the latest '
        'copy and reloads the list', () async {
      await open();
      repo.writeFailure = const ApiFailure(ApiFailureKind.versionConflict);
      vm().change(ProfileFields.shortName, 'New');
      await vm().save();
      expect(state().form.formMessage, Strings.errVersionConflict);
      expect(state().form.offerReload, isTrue);

      repo.schools = <PlatformSchool>[
        platformSchoolOf(
          platformSchoolJson(version: 9, name: 'Changed Elsewhere'),
        ),
        repo.schools[1],
      ];
      final int lists = repo.listedPages.length;
      await vm().reload();
      expect(repo.gets, <int>[1]);
      expect(state().original?.profile.version, 9);
      expect(state().form.value(ProfileFields.name), 'Changed Elsewhere');
      expect(state().form.failure, isNull);
      expect(state().canSave, isFalse);
      expect(repo.listedPages.length, lists + 1);
    });

    test('reload of a vanished school shows not found', () async {
      await open();
      repo.getFailure = const ApiFailure(ApiFailureKind.notFound);
      await vm().reload();
      expect(state().form.formMessage, Strings.errNotFound);
    });

    test('no default campus: campus edits are not possible', () async {
      repo.schools = <PlatformSchool>[
        platformSchoolOf(platformSchoolJson(campus: null)),
      ];
      await c.read(platformSchoolListControllerProvider.notifier).reload();
      await open();
      expect(state().hasDefaultCampus, isFalse);
      vm().change(CampusFields.city, 'Mysuru');
      expect(state().canSave, isFalse);
      vm().change(ProfileFields.shortName, 'X');
      await vm().save();
      expect(repo.patches, hasLength(1));
      expect(repo.campusPatches, isEmpty);
    });
  });
}
