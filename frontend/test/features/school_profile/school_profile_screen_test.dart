import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:school_api_client/school_api_client.dart';
import 'package:school_platform/core/errors/api_failure.dart';
import 'package:school_platform/core/l10n/strings.dart';
import 'package:school_platform/core/tenancy/active_school_controller.dart';
import 'package:school_platform/features/school_profile/data/school_profile_repository.dart';
import 'package:school_platform/shared/school_config/campus_form.dart';
import 'package:school_platform/shared/school_config/profile_form.dart';
import 'package:school_platform/features/school_profile/presentation/screens/school_profile_screen.dart';
import 'package:school_platform/features/school_profile/presentation/view_models/school_profile_view_model.dart';

import 'package:school_platform/shared/forms/current_year.dart';

import '../../support/school_fixtures.dart';

class _FixedSchool extends ActiveSchoolController {
  @override
  int? build() => 1;
}

void main() {
  late FakeSchoolProfileRepository repo;

  setUp(() {
    repo = FakeSchoolProfileRepository(
      campuses: <Campus>[
        campusOf(campusJson()),
        campusOf(
          campusJson(id: 11, code: 'ANNEX', name: 'Annex', isDefault: false),
        ),
      ],
    );
  });

  Future<void> pump(
    WidgetTester tester, {
    bool canEdit = true,
    bool canFinalize = false,
    Size size = const Size(1200, 1000),
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        retry: (_, _) => null,
        overrides: [
          schoolProfileRepositoryProvider.overrideWithValue(repo),
          activeSchoolControllerProvider.overrideWith(_FixedSchool.new),
          canEditSchoolProfileProvider.overrideWithValue(canEdit),
          canFinalizeSchoolCodeProvider.overrideWithValue(canFinalize),
          currentYearProvider.overrideWithValue(2026),
        ],
        child: const MaterialApp(home: Scaffold(body: SchoolProfileScreen())),
      ),
    );
  }

  FilledButton button(WidgetTester tester, String key) =>
      tester.widget<FilledButton>(find.byKey(Key(key)));

  Finder field(String prefix, String name) => find.byKey(Key('$prefix-$name'));

  Future<void> type(WidgetTester tester, Finder f, String text) async {
    await tester.ensureVisible(f);
    await tester.enterText(f, text);
    await tester.pump();
  }

  group('School screen', () {
    testWidgets('loading, then profile details and campuses with badges', (
      WidgetTester tester,
    ) async {
      await pump(tester);
      expect(find.byKey(const Key('profile-loading')), findsOneWidget);
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('profile-details')), findsOneWidget);
      expect(find.text('Synthetic Public School'), findsOneWidget);
      expect(find.text('SPS-001'), findsOneWidget);
      expect(find.text('CBSE'), findsOneWidget);
      expect(find.text(Strings.notSet), findsWidgets);
      expect(find.byKey(const Key('campus-tile-10')), findsOneWidget);
      expect(find.byKey(const Key('campus-tile-11')), findsOneWidget);
      expect(find.byKey(const Key('campus-default-badge')), findsOneWidget);
      expect(find.text(Strings.statusActive), findsNWidgets(2));
      expect(
        find.textContaining('MAIN · Bengaluru, Karnataka'),
        findsOneWidget,
      );
      expect(find.byKey(const Key('school-edit')), findsOneWidget);
      expect(find.byKey(const Key('add-campus')), findsOneWidget);
      expect(find.byKey(const Key('campus-menu-10')), findsOneWidget);
    });

    testWidgets('no edit controls without the editor role (UX only)', (
      WidgetTester tester,
    ) async {
      await pump(tester, canEdit: false);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('profile-details')), findsOneWidget);
      expect(find.byKey(const Key('school-edit')), findsNothing);
      expect(find.byKey(const Key('add-campus')), findsNothing);
      expect(find.byKey(const Key('campus-menu-10')), findsNothing);
    });

    testWidgets('error with retry; empty campus list', (
      WidgetTester tester,
    ) async {
      repo
        ..loadFailure = const ApiFailure(ApiFailureKind.network)
        ..campuses = <Campus>[];
      await pump(tester);
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('profile-error')), findsOneWidget);
      expect(find.text(Strings.errNetwork), findsOneWidget);
      expect(find.byKey(const Key('campuses-empty')), findsOneWidget);

      await tester.tap(find.byKey(const Key('retry')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('profile-details')), findsOneWidget);
      expect(repo.loads, 2);
    });

    testWidgets('campus list error with retry', (WidgetTester tester) async {
      repo.listFailure = const ApiFailure(ApiFailureKind.permissionDenied);
      await pump(tester);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('campuses-error')), findsOneWidget);
      expect(find.text(Strings.errPermissionDenied), findsOneWidget);
      await tester.tap(find.byKey(const Key('retry')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('campus-tile-10')), findsOneWidget);
    });

    testWidgets('make default from the campus menu; the list reloads', (
      WidgetTester tester,
    ) async {
      await pump(tester);
      await tester.pumpAndSettle();

      // The default campus offers no Make default / Deactivate.
      await tester.tap(find.byKey(const Key('campus-menu-10')));
      await tester.pumpAndSettle();
      expect(find.text(Strings.makeDefault), findsNothing);
      expect(find.text(Strings.deactivate), findsNothing);
      await tester.tapAt(Offset.zero);
      await tester.pumpAndSettle();

      final int lists = repo.lists;
      await tester.tap(find.byKey(const Key('campus-menu-11')));
      await tester.pumpAndSettle();
      await tester.tap(find.text(Strings.makeDefault));
      await tester.pumpAndSettle();

      expect(repo.campusPatches.single.$2.isDefault, isTrue);
      expect(repo.lists, lists + 1);
    });

    testWidgets(
      'CAMPUS_STATE_CONFLICT shows a client string, never the detail',
      (WidgetTester tester) async {
        const String detail = 'SERVER DETAIL: campus 11 rule R-7 violated';
        await pump(tester);
        await tester.pumpAndSettle();
        repo.writeFailure = const ApiFailure(
          ApiFailureKind.stateConflict,
          code: 'CAMPUS_STATE_CONFLICT',
          detail: detail,
        );
        await tester.tap(find.byKey(const Key('campus-menu-11')));
        await tester.pumpAndSettle();
        await tester.tap(find.text(Strings.deactivate));
        await tester.pumpAndSettle();
        // Another campus is active and ANNEX is not the default, so no
        // specific rule is known to the client: the campus fallback.
        expect(find.text(Strings.errCampusStateConflict), findsOneWidget);
        expect(find.textContaining('SERVER DETAIL'), findsNothing);
      },
    );

    testWidgets('VERSION_CONFLICT on a campus action offers Reload', (
      WidgetTester tester,
    ) async {
      await pump(tester);
      await tester.pumpAndSettle();
      repo.writeFailure = const ApiFailure(ApiFailureKind.versionConflict);
      await tester.tap(find.byKey(const Key('campus-menu-11')));
      await tester.pumpAndSettle();
      await tester.tap(find.text(Strings.makeDefault));
      await tester.pumpAndSettle();
      expect(find.text(Strings.errVersionConflict), findsOneWidget);
      final int lists = repo.lists;
      await tester.tap(find.widgetWithText(SnackBarAction, Strings.reload));
      await tester.pumpAndSettle();
      expect(repo.lists, lists + 1);
    });
  });

  group('edit profile form', () {
    Future<void> openForm(WidgetTester tester, {Size? size}) async {
      await pump(tester, size: size ?? const Size(1200, 1000));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('school-edit')));
      await tester.pumpAndSettle();
    }

    testWidgets('Save is disabled until something changes; only changed '
        'fields are sent; the screen updates', (WidgetTester tester) async {
      await openForm(tester);
      expect(find.text(Strings.editSchoolProfile), findsOneWidget);
      expect(find.byKey(const Key('profile-code-readonly')), findsOneWidget);
      expect(button(tester, 'profile-save').onPressed, isNull);

      await type(tester, field('profile-field', ProfileFields.name), 'Renamed');
      expect(button(tester, 'profile-save').onPressed, isNotNull);

      await tester.tap(find.byKey(const Key('profile-save')));
      await tester.pumpAndSettle();

      expect(repo.profilePatches.single.name, 'Renamed');
      expect(repo.profilePatches.single.shortName, isNull);
      expect(find.text(Strings.editSchoolProfile), findsNothing);
      expect(find.text('Renamed'), findsOneWidget);
      expect(find.text(Strings.saved), findsOneWidget);
    });

    testWidgets('client field errors are shown and block the request', (
      WidgetTester tester,
    ) async {
      await openForm(tester);
      await type(tester, field('profile-field', ProfileFields.name), 'Padded ');
      await type(
        tester,
        field('profile-field', ProfileFields.udiseCode),
        '123',
      );
      await type(
        tester,
        field('profile-field', ProfileFields.contactPhone),
        '12345',
      );
      await tester.tap(find.byKey(const Key('profile-save')));
      await tester.pumpAndSettle();

      expect(find.text(Strings.errEdgeSpaces), findsOneWidget);
      expect(find.text(Strings.errUdise), findsOneWidget);
      expect(find.text(Strings.errPhone), findsOneWidget);
      expect(repo.profilePatches, isEmpty);
    });

    testWidgets('server VALIDATION_FAILED errors appear on their fields', (
      WidgetTester tester,
    ) async {
      await openForm(tester);
      repo.writeFailure = const ApiFailure(
        ApiFailureKind.validation,
        fieldErrors: <String, String>{'website': 'Website is not reachable'},
      );
      await type(
        tester,
        field('profile-field', ProfileFields.website),
        'https://synthetic.example.invalid',
      );
      await tester.tap(find.byKey(const Key('profile-save')));
      await tester.pumpAndSettle();

      final TextField website = tester.widget<TextField>(
        field('profile-field', ProfileFields.website),
      );
      expect(website.decoration?.errorText, 'Website is not reachable');
      expect(find.text(Strings.errValidation), findsOneWidget);
    });

    testWidgets('VERSION_CONFLICT: message and Reload brings the latest', (
      WidgetTester tester,
    ) async {
      await openForm(tester);
      repo.writeFailure = const ApiFailure(ApiFailureKind.versionConflict);
      await type(tester, field('profile-field', ProfileFields.shortName), 'X');
      await tester.tap(find.byKey(const Key('profile-save')));
      await tester.pumpAndSettle();

      expect(find.text(Strings.errVersionConflict), findsOneWidget);
      repo.profile = profileOf(profileJson(version: 8, name: 'Latest Name'));
      await tester.tap(find.byKey(const Key('form-reload')));
      await tester.pumpAndSettle();

      expect(find.text(Strings.errVersionConflict), findsNothing);
      final TextField name = tester.widget<TextField>(
        field('profile-field', ProfileFields.name),
      );
      expect(name.controller?.text, 'Latest Name');
      expect(button(tester, 'profile-save').onPressed, isNull);
    });

    testWidgets('PERMISSION_DENIED message (mobile width, full screen)', (
      WidgetTester tester,
    ) async {
      await openForm(tester, size: const Size(400, 800));
      repo.writeFailure = const ApiFailure(ApiFailureKind.permissionDenied);
      await type(tester, field('profile-field', ProfileFields.shortName), 'X');
      await tester.tap(find.byKey(const Key('profile-save')));
      await tester.pumpAndSettle();
      expect(find.text(Strings.errPermissionDenied), findsOneWidget);
      expect(find.byKey(const Key('form-reload')), findsNothing);
    });
  });

  group('campus form', () {
    testWidgets('add campus: code upper-cased as typed; DUPLICATE_CODE on the '
        'code field', (WidgetTester tester) async {
      await pump(tester);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('add-campus')));
      await tester.pumpAndSettle();
      expect(button(tester, 'campus-save').onPressed, isNull);

      await type(tester, field('campus-field', CampusFields.code), 'north-1');
      await type(tester, field('campus-field', CampusFields.name), 'North');
      final TextField code = tester.widget<TextField>(
        field('campus-field', CampusFields.code),
      );
      expect(code.controller?.text, 'NORTH-1');

      repo.writeFailure = const ApiFailure(
        ApiFailureKind.duplicateCode,
        fieldErrors: <String, String>{'code': 'already used'},
      );
      await tester.tap(find.byKey(const Key('campus-save')));
      await tester.pumpAndSettle();

      expect(repo.creates.single.code, 'NORTH-1');
      expect(
        tester
            .widget<TextField>(field('campus-field', CampusFields.code))
            .decoration
            ?.errorText,
        Strings.errDuplicateCode,
      );
    });

    testWidgets('add campus: invalid PIN shown on its field', (
      WidgetTester tester,
    ) async {
      await pump(tester);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('add-campus')));
      await tester.pumpAndSettle();
      await type(tester, field('campus-field', CampusFields.code), 'NORTH');
      await type(tester, field('campus-field', CampusFields.name), 'North');
      await type(tester, field('campus-field', CampusFields.pinCode), '0123');
      await tester.tap(find.byKey(const Key('campus-save')));
      await tester.pumpAndSettle();
      expect(find.text(Strings.errPinCode), findsOneWidget);
      expect(repo.creates, isEmpty);
    });

    testWidgets('edit campus: the code is read-only; the name is sent', (
      WidgetTester tester,
    ) async {
      await pump(tester);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('campus-menu-11')));
      await tester.pumpAndSettle();
      await tester.tap(find.text(Strings.edit).last);
      await tester.pumpAndSettle();

      expect(find.text(Strings.editCampus), findsOneWidget);
      final TextField code = tester.widget<TextField>(
        field('campus-field', CampusFields.code),
      );
      expect(code.readOnly, isTrue);
      expect(code.controller?.text, 'ANNEX');

      await type(
        tester,
        field('campus-field', CampusFields.name),
        'Annex Block',
      );
      await tester.tap(find.byKey(const Key('campus-save')));
      await tester.pumpAndSettle();
      expect(repo.campusPatches.single.$2.name, 'Annex Block');
      expect(find.text('Annex Block'), findsOneWidget);
    });
  });

  group('permanent school code (M2-01b)', () {
    const String warning =
        'Your school code will be SPS-BLR. This is permanent. It cannot be '
        'changed later, by you or anyone else. Staff and parents will use '
        'it to find your school. Do not include student or staff names, '
        'phone numbers or other personal details.';

    setUp(() {
      repo.profile = profileOf(profileJson(code: 'TMP-23456789'));
    });

    Finder codeField() => find.byKey(const Key('school-code-field'));

    Future<void> openDialog(WidgetTester tester) async {
      await tester.tap(find.byKey(const Key('school-code-set')));
      await tester.pumpAndSettle();
    }

    Future<void> enterAndContinue(WidgetTester tester, String code) async {
      await type(tester, codeField(), code);
      await tester.tap(find.byKey(const Key('school-code-continue')));
      await tester.pumpAndSettle();
    }

    testWidgets('Principal: Temporary chip, set the code after the '
        'permanence warning; then Permanent since and no button', (
      WidgetTester tester,
    ) async {
      await pump(tester, canFinalize: true);
      await tester.pumpAndSettle();
      expect(find.text('TMP-23456789'), findsOneWidget);
      expect(find.text(Strings.codeTemporary), findsOneWidget);
      expect(find.byKey(const Key('school-code-hint')), findsNothing);

      await openDialog(tester);
      expect(find.text('Current code: TMP-23456789'), findsOneWidget);
      // Typed in lower case: the formatter upper-cases it.
      await enterAndContinue(tester, 'sps-blr');

      expect(find.text(Strings.confirmSchoolCodeTitle), findsOneWidget);
      expect(find.text(warning), findsOneWidget);
      expect(find.text(Strings.goBack), findsOneWidget);
      expect(find.text(Strings.setCodePermanently), findsOneWidget);
      expect(repo.finalizations, isEmpty);

      await tester.tap(find.byKey(const Key('school-code-confirm')));
      await tester.pumpAndSettle();

      expect(repo.finalizations, <(String, int)>[('SPS-BLR', 3)]);
      expect(find.byType(Dialog), findsNothing);
      expect(find.text(Strings.schoolCodeSet), findsOneWidget);
      expect(find.text('SPS-BLR'), findsOneWidget);
      expect(find.text('Permanent since 18 Dec 2026'), findsOneWidget);
      expect(find.byKey(const Key('school-code-set')), findsNothing);
      expect(find.byKey(const Key('school-code-hint')), findsNothing);
    });

    testWidgets('other roles: read-only code with the hint, no button', (
      WidgetTester tester,
    ) async {
      await pump(tester);
      await tester.pumpAndSettle();
      expect(find.text(Strings.codeTemporary), findsOneWidget);
      expect(find.byKey(const Key('school-code-set')), findsNothing);
      expect(find.text(Strings.schoolCodeFinalizerHint), findsOneWidget);
    });

    testWidgets('a finalized code shows Permanent since, for every role', (
      WidgetTester tester,
    ) async {
      repo.profile = profileOf(
        profileJson(code: 'SPS-BLR', codeFinalizedAt: '2026-11-02T12:00:00Z'),
      );
      await pump(tester, canFinalize: true);
      await tester.pumpAndSettle();
      expect(find.text('Permanent since 2 Nov 2026'), findsOneWidget);
      expect(find.byKey(const Key('school-code-set')), findsNothing);
      expect(find.byKey(const Key('school-code-hint')), findsNothing);
    });

    testWidgets('client rules block the request: TMP- prefix, reserved word '
        'and format', (WidgetTester tester) async {
      await pump(tester, canFinalize: true);
      await tester.pumpAndSettle();
      await openDialog(tester);

      await enterAndContinue(tester, 'TMP-ABCD');
      expect(find.text(Strings.errSchoolCodeTemporary), findsOneWidget);
      expect(find.text(Strings.confirmSchoolCodeTitle), findsNothing);

      await type(tester, codeField(), 'admin');
      expect(find.text(Strings.errSchoolCodeReserved), findsOneWidget);

      await type(tester, codeField(), 'AB--CD');
      expect(find.text(Strings.errSchoolCodeDoubleHyphen), findsOneWidget);

      await type(tester, codeField(), '-AB');
      expect(find.text(Strings.errSchoolCodeFormat), findsOneWidget);
      await tester.tap(find.byKey(const Key('school-code-continue')));
      await tester.pumpAndSettle();
      expect(find.text(Strings.confirmSchoolCodeTitle), findsNothing);
      expect(repo.finalizations, isEmpty);
    });

    testWidgets('Go back keeps the code; nothing is sent', (
      WidgetTester tester,
    ) async {
      await pump(tester, canFinalize: true);
      await tester.pumpAndSettle();
      await openDialog(tester);
      await enterAndContinue(tester, 'SPS-BLR');
      await tester.tap(find.byKey(const Key('form-cancel')));
      await tester.pumpAndSettle();
      expect(find.text(Strings.setSchoolCode), findsWidgets);
      expect(tester.widget<TextField>(codeField()).controller!.text, 'SPS-BLR');
      expect(repo.finalizations, isEmpty);
    });

    testWidgets('DUPLICATE_CODE: back to the field with its error', (
      WidgetTester tester,
    ) async {
      repo.finalizeFailures.add(
        const ApiFailure(
          ApiFailureKind.duplicateCode,
          code: 'DUPLICATE_CODE',
          detail: 'SERVER DETAIL',
        ),
      );
      await pump(tester, canFinalize: true);
      await tester.pumpAndSettle();
      await openDialog(tester);
      await enterAndContinue(tester, 'SPS-BLR');
      await tester.tap(find.byKey(const Key('school-code-confirm')));
      await tester.pumpAndSettle();

      expect(find.text(Strings.errSchoolCodeUsed), findsOneWidget);
      expect(find.byKey(const Key('form-message')), findsNothing);
      expect(find.textContaining('SERVER DETAIL'), findsNothing);
      expect(codeField(), findsOneWidget);

      // A new code clears the error and can be sent.
      await enterAndContinue(tester, 'SPS-BLR2');
      await tester.tap(find.byKey(const Key('school-code-confirm')));
      await tester.pumpAndSettle();
      expect(repo.finalizations.last, ('SPS-BLR2', 3));
      expect(find.byType(Dialog), findsNothing);
    });

    testWidgets('SCHOOL_CODE_STATE_CONFLICT: reloads and says the code is '
        'already set; nothing more can be sent', (WidgetTester tester) async {
      await pump(tester, canFinalize: true);
      await tester.pumpAndSettle();
      await openDialog(tester);
      await enterAndContinue(tester, 'SPS-BLR');
      // Someone else set it meanwhile.
      repo
        ..finalizeFailures.add(
          const ApiFailure(
            ApiFailureKind.stateConflict,
            code: 'SCHOOL_CODE_STATE_CONFLICT',
          ),
        )
        ..profile = profileOf(
          profileJson(
            code: 'OTHER-1',
            codeFinalizedAt: '2026-12-17T12:00:00Z',
            version: 4,
          ),
        );
      final int loads = repo.loads;
      await tester.tap(find.byKey(const Key('school-code-confirm')));
      await tester.pumpAndSettle();

      expect(repo.loads, loads + 1);
      expect(find.text(Strings.errSchoolCodeAlreadySet), findsOneWidget);
      expect(
        tester
            .widget<FilledButton>(find.byKey(const Key('school-code-continue')))
            .onPressed,
        isNull,
      );
      await tester.tap(find.byTooltip(Strings.cancel));
      await tester.pumpAndSettle();
      expect(find.text('Permanent since 17 Dec 2026'), findsOneWidget);
      expect(find.byKey(const Key('school-code-set')), findsNothing);
    });

    testWidgets('VERSION_CONFLICT: still on the confirmation with a message; '
        'sent again only when confirmed again', (WidgetTester tester) async {
      await pump(tester, canFinalize: true);
      await tester.pumpAndSettle();
      await openDialog(tester);
      await enterAndContinue(tester, 'SPS-BLR');
      repo
        ..finalizeFailures.add(const ApiFailure(ApiFailureKind.versionConflict))
        ..profile = profileOf(profileJson(code: 'TMP-23456789', version: 5));
      await tester.tap(find.byKey(const Key('school-code-confirm')));
      await tester.pumpAndSettle();

      expect(repo.finalizations, <(String, int)>[('SPS-BLR', 3)]);
      expect(find.text(Strings.errSchoolCodeDetailsChanged), findsOneWidget);
      expect(find.text(warning), findsOneWidget);
      expect(find.byKey(const Key('form-reload')), findsNothing);

      await tester.tap(find.byKey(const Key('school-code-confirm')));
      await tester.pumpAndSettle();
      expect(repo.finalizations.last, ('SPS-BLR', 5));
      expect(find.byType(Dialog), findsNothing);
    });

    testWidgets('the confirm button is disabled while saving', (
      WidgetTester tester,
    ) async {
      repo.writeGate = Completer<void>();
      await pump(tester, canFinalize: true);
      await tester.pumpAndSettle();
      await openDialog(tester);
      await enterAndContinue(tester, 'SPS-BLR');
      await tester.tap(find.byKey(const Key('school-code-confirm')));
      await tester.pump();

      expect(button(tester, 'school-code-confirm').onPressed, isNull);
      expect(
        tester
            .widget<TextButton>(find.byKey(const Key('form-cancel')))
            .onPressed,
        isNull,
      );
      expect(find.byType(LinearProgressIndicator), findsOneWidget);
      await tester.tap(find.byKey(const Key('school-code-confirm')));
      repo.writeGate!.complete();
      await tester.pumpAndSettle();
      expect(repo.finalizations, hasLength(1));
      expect(find.byType(Dialog), findsNothing);
    });
  });
}
