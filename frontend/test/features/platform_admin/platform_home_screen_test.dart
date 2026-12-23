import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:school_api_client/school_api_client.dart';
import 'package:school_platform/core/errors/api_failure.dart';
import 'package:school_platform/core/l10n/strings.dart';
import 'package:school_platform/features/platform_admin/data/platform_school_repository.dart';
import 'package:school_platform/features/platform_admin/domain/platform_school_form.dart';
import 'package:school_platform/features/platform_admin/presentation/platform_home_screen.dart';
import 'package:school_platform/shared/forms/current_year.dart';
import 'package:school_platform/shared/school_config/campus_form.dart';
import 'package:school_platform/shared/school_config/profile_form.dart';

import '../../support/platform_fixtures.dart';

void main() {
  late FakePlatformSchoolRepository repo;

  setUp(() => repo = FakePlatformSchoolRepository());

  Future<void> pump(
    WidgetTester tester, {
    Size size = const Size(1200, 1000),
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        retry: (_, _) => null,
        overrides: [
          platformSchoolRepositoryProvider.overrideWithValue(repo),
          currentYearProvider.overrideWithValue(2026),
        ],
        child: const MaterialApp(home: PlatformHomeScreen()),
      ),
    );
  }

  Finder field(String name) => find.byKey(Key('platform-field-$name'));
  FilledButton save(WidgetTester tester) => tester.widget<FilledButton>(
    find.byKey(const Key('platform-school-save')),
  );

  Future<void> type(WidgetTester tester, String name, String text) async {
    await tester.ensureVisible(field(name));
    await tester.enterText(field(name), text);
    await tester.pump();
  }

  Future<void> openMenu(WidgetTester tester, int id, String action) async {
    await tester.tap(find.byKey(Key('school-menu-$id')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(Key('school-action-$action')));
    await tester.pumpAndSettle();
  }

  group('school list', () {
    testWidgets('Temporary or Permanent code chip per school (M2-01b), also '
        'in the edit dialog; mobile width', (WidgetTester tester) async {
      repo.schools = <PlatformSchool>[
        platformSchoolOf(platformSchoolJson()),
        platformSchoolOf(
          platformSchoolJson(
            id: 2,
            name: 'Second Synthetic School',
            code: 'SSS-BLR',
            codeFinalizedAt: '2026-12-01T12:00:00Z',
          ),
        ),
      ];
      await pump(tester, size: const Size(400, 800));
      await tester.pumpAndSettle();

      expect(
        find.descendant(
          of: find.byKey(const Key('school-code-status-1')),
          matching: find.text(Strings.codeTemporary),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byKey(const Key('school-code-status-2')),
          matching: find.text(Strings.codePermanent),
        ),
        findsOneWidget,
      );

      await openMenu(tester, 2, 'edit');
      expect(
        find.descendant(
          of: find.byKey(const Key('profile-code-status')),
          matching: find.text(Strings.codePermanent),
        ),
        findsOneWidget,
      );
      expect(find.text('${Strings.fieldSchoolCode}: SSS-BLR'), findsOneWidget);
      await tester.tap(find.byTooltip(Strings.cancel));
      await tester.pumpAndSettle();

      await openMenu(tester, 1, 'edit');
      expect(
        find.descendant(
          of: find.byKey(const Key('profile-code-status')),
          matching: find.text(Strings.codeTemporary),
        ),
        findsOneWidget,
      );
    });

    testWidgets('Add school shows no code chip', (WidgetTester tester) async {
      await pump(tester);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('add-school')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('profile-code-status')), findsNothing);
    });

    testWidgets('loading, then name, code, place and status chip', (
      WidgetTester tester,
    ) async {
      await pump(tester);
      expect(find.byKey(const Key('schools-loading')), findsOneWidget);
      await tester.pumpAndSettle();

      expect(find.text(Strings.platformTitle), findsOneWidget);
      expect(find.text('Synthetic Public School'), findsOneWidget);
      expect(
        find.textContaining('TMP-23456789 · Bengaluru, Karnataka'),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byKey(const Key('school-status-1')),
          matching: find.text(Strings.statusActive),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byKey(const Key('school-status-2')),
          matching: find.text(Strings.statusSuspended),
        ),
        findsOneWidget,
      );
      expect(find.byKey(const Key('add-school')), findsOneWidget);
    });

    testWidgets('empty state', (WidgetTester tester) async {
      repo.schools = <PlatformSchool>[];
      await pump(tester);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('schools-empty')), findsOneWidget);
      expect(find.byKey(const Key('add-school')), findsOneWidget);
    });

    testWidgets('offline state with retry', (WidgetTester tester) async {
      repo.listFailure = const ApiFailure(ApiFailureKind.network);
      await pump(tester, size: const Size(400, 800));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('schools-offline')), findsOneWidget);
      expect(find.text(Strings.offlineTitle), findsOneWidget);
      await tester.tap(find.byKey(const Key('retry')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('school-tile-1')), findsOneWidget);
    });

    testWidgets('error state shows a fixed message, never the detail', (
      WidgetTester tester,
    ) async {
      repo.listFailure = const ApiFailure(
        ApiFailureKind.permissionDenied,
        detail: 'SERVER DETAIL',
      );
      await pump(tester);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('schools-error')), findsOneWidget);
      expect(find.text(Strings.errPermissionDenied), findsOneWidget);
      expect(find.textContaining('SERVER DETAIL'), findsNothing);
    });

    testWidgets('pages are read from the server', (WidgetTester tester) async {
      repo.totalPages = 2;
      await pump(tester);
      await tester.pumpAndSettle();
      expect(find.text(Strings.pageOf(1, 2)), findsOneWidget);
      await tester.tap(find.byKey(const Key('schools-next')));
      await tester.pumpAndSettle();
      expect(repo.listedPages.last, 1);
      expect(find.text(Strings.pageOf(2, 2)), findsOneWidget);
    });
  });

  group('suspend and reactivate', () {
    testWidgets('suspend asks for confirmation; the reason is sent', (
      WidgetTester tester,
    ) async {
      await pump(tester);
      await tester.pumpAndSettle();
      await openMenu(tester, 1, 'suspend');
      expect(
        find.text(Strings.suspendSchoolTitle('Synthetic Public School')),
        findsOneWidget,
      );

      await tester.enterText(
        find.byKey(const Key('status-reason')),
        'Unpaid invoice',
      );
      await tester.tap(find.byKey(const Key('status-confirm')));
      await tester.pumpAndSettle();

      expect(repo.patches.single.$2.status, SchoolStatus.SUSPENDED);
      expect(repo.patches.single.$2.statusReason, 'Unpaid invoice');
      expect(find.text(Strings.schoolSuspended), findsOneWidget);
      expect(
        find.descendant(
          of: find.byKey(const Key('school-status-1')),
          matching: find.text(Strings.statusSuspended),
        ),
        findsOneWidget,
      );
    });

    testWidgets('cancel sends nothing; a blank reason is refused', (
      WidgetTester tester,
    ) async {
      await pump(tester);
      await tester.pumpAndSettle();
      await openMenu(tester, 2, 'reactivate');
      await tester.enterText(find.byKey(const Key('status-reason')), '   ');
      await tester.tap(find.byKey(const Key('status-confirm')));
      await tester.pumpAndSettle();
      expect(find.text(Strings.errBlank), findsOneWidget);
      await tester.tap(find.text(Strings.cancel));
      await tester.pumpAndSettle();
      expect(repo.patches, isEmpty);
    });

    testWidgets('VERSION_CONFLICT offers Reload', (WidgetTester tester) async {
      await pump(tester);
      await tester.pumpAndSettle();
      repo.writeFailure = const ApiFailure(ApiFailureKind.versionConflict);
      await openMenu(tester, 2, 'reactivate');
      await tester.tap(find.byKey(const Key('status-confirm')));
      await tester.pumpAndSettle();
      expect(find.text(Strings.errVersionConflict), findsOneWidget);
      final int lists = repo.listedPages.length;
      await tester.tap(find.widgetWithText(SnackBarAction, Strings.reload));
      await tester.pumpAndSettle();
      expect(repo.listedPages.length, lists + 1);
    });
  });

  group('school form', () {
    testWidgets('add school: required errors, then created; Save disabled '
        'while saving', (WidgetTester tester) async {
      await pump(tester);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('add-school')));
      await tester.pumpAndSettle();
      expect(find.text(Strings.addSchool), findsWidgets);
      expect(find.byKey(const Key('platform-new-school-note')), findsOneWidget);
      expect(field(PlatformSchoolFields.campusName), findsNothing);
      expect(find.byKey(const Key('profile-code-readonly')), findsNothing);
      expect(save(tester).onPressed, isNull);

      await type(tester, ProfileFields.name, 'New Synthetic School');
      await tester.tap(find.byKey(const Key('platform-school-save')));
      await tester.pumpAndSettle();
      expect(find.text(Strings.errRequired), findsWidgets);
      expect(repo.creates, isEmpty);

      await type(tester, ProfileFields.shortName, 'NSS');
      await type(tester, ProfileFields.contactPhone, '9876543210');
      await type(tester, CampusFields.line1, '1 Synthetic Road');
      await type(tester, CampusFields.city, 'Mysuru');
      await tester.ensureVisible(field(CampusFields.state));
      await tester.tap(field(CampusFields.state));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Karnataka').last);
      await tester.pumpAndSettle();
      await type(tester, CampusFields.pinCode, '570001');

      repo.writeGate = Completer<void>();
      await tester.tap(find.byKey(const Key('platform-school-save')));
      await tester.pump();
      expect(save(tester).onPressed, isNull);
      repo.writeGate!.complete();
      await tester.pumpAndSettle();

      expect(repo.creates.single.address.state, 'KA');
      expect(find.text(Strings.schoolAdded), findsOneWidget);
      expect(find.text('New Synthetic School'), findsOneWidget);
    });

    testWidgets('edit school: code read-only; profile and campus name sent', (
      WidgetTester tester,
    ) async {
      await pump(tester);
      await tester.pumpAndSettle();
      await openMenu(tester, 1, 'edit');
      expect(find.text(Strings.editSchool), findsOneWidget);
      expect(
        find.text('${Strings.fieldSchoolCode}: TMP-23456789'),
        findsOneWidget,
      );
      expect(save(tester).onPressed, isNull);

      await type(tester, ProfileFields.name, 'Renamed Synthetic School');
      await type(tester, PlatformSchoolFields.campusName, 'City campus');
      await tester.tap(find.byKey(const Key('platform-school-save')));
      await tester.pumpAndSettle();

      expect(repo.patches.single.$2.name, 'Renamed Synthetic School');
      expect(repo.campusPatches.single.$2.name, 'City campus');
      expect(find.text(Strings.editSchool), findsNothing);
      expect(find.text('Renamed Synthetic School'), findsOneWidget);
    });

    testWidgets('edit: VERSION_CONFLICT then Reload brings the latest', (
      WidgetTester tester,
    ) async {
      await pump(tester);
      await tester.pumpAndSettle();
      await openMenu(tester, 1, 'edit');
      repo.writeFailure = const ApiFailure(ApiFailureKind.versionConflict);
      await type(tester, ProfileFields.shortName, 'X');
      await tester.tap(find.byKey(const Key('platform-school-save')));
      await tester.pumpAndSettle();
      expect(find.text(Strings.errVersionConflict), findsOneWidget);

      repo.schools = <PlatformSchool>[
        platformSchoolOf(platformSchoolJson(version: 8, name: 'Latest Name')),
        repo.schools[1],
      ];
      await tester.tap(find.byKey(const Key('form-reload')));
      await tester.pumpAndSettle();
      expect(find.text(Strings.errVersionConflict), findsNothing);
      expect(
        tester.widget<TextField>(field(ProfileFields.name)).controller?.text,
        'Latest Name',
      );
      expect(save(tester).onPressed, isNull);
    });

    testWidgets('edit a school without a default campus (mobile width)', (
      WidgetTester tester,
    ) async {
      repo.schools = <PlatformSchool>[
        platformSchoolOf(platformSchoolJson(campus: null)),
      ];
      await pump(tester, size: const Size(400, 800));
      await tester.pumpAndSettle();
      await openMenu(tester, 1, 'edit');
      expect(
        find.byKey(const Key('platform-no-default-campus')),
        findsOneWidget,
      );
      expect(field(PlatformSchoolFields.campusName), findsNothing);
      expect(field(CampusFields.line1), findsNothing);
    });
  });
}
