import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:school_api_client/school_api_client.dart';
import 'package:school_platform/core/errors/api_failure.dart';
import 'package:school_platform/core/l10n/strings.dart';
import 'package:school_platform/core/tenancy/active_school_controller.dart';
import 'package:school_platform/features/academic_structure/data/academic_structure_repository.dart';
import 'package:school_platform/features/academic_structure/domain/academic_forms.dart';
import 'package:school_platform/features/academic_structure/presentation/screens/academic_structure_screen.dart';
import 'package:school_platform/features/academic_structure/presentation/view_models/academic_structure_view_model.dart';
import 'package:school_platform/features/school_profile/data/school_profile_repository.dart';

import '../../support/academic_fixtures.dart';
import '../../support/school_fixtures.dart';

class _FixedSchool extends ActiveSchoolController {
  @override
  int? build() => 1;
}

void main() {
  late FakeAcademicStructureRepository repo;
  late FakeSchoolProfileRepository schoolRepo;

  setUp(() {
    repo = FakeAcademicStructureRepository();
    schoolRepo = FakeSchoolProfileRepository(
      campuses: <Campus>[
        campusOf(campusJson()),
        campusOf(
          campusJson(
            id: 11,
            code: 'ANNEX',
            name: 'Annex Campus',
            isDefault: false,
          ),
        ),
        campusOf(
          campusJson(
            id: 12,
            code: 'OLD',
            name: 'Closed Campus',
            isDefault: false,
            status: 'INACTIVE',
          ),
        ),
      ],
    );
  });

  Future<void> pump(
    WidgetTester tester, {
    bool canManage = true,
    bool? canManageSubjects,
    Size size = const Size(1200, 1000),
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        retry: (_, _) => null,
        overrides: [
          academicStructureRepositoryProvider.overrideWithValue(repo),
          schoolProfileRepositoryProvider.overrideWithValue(schoolRepo),
          activeSchoolControllerProvider.overrideWith(_FixedSchool.new),
          canManageAcademicStructureProvider.overrideWithValue(canManage),
          canManageSubjectsProvider.overrideWithValue(
            canManageSubjects ?? canManage,
          ),
        ],
        child: const MaterialApp(
          home: Scaffold(body: AcademicStructureScreen()),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> openTab(WidgetTester tester, String key) async {
    await tester.tap(find.byKey(Key(key)));
    await tester.pumpAndSettle();
  }

  Future<void> type(WidgetTester tester, String key, String text) async {
    final Finder f = find.byKey(Key(key));
    await tester.ensureVisible(f);
    await tester.enterText(f, text);
    await tester.pump();
  }

  Future<void> tapKey(WidgetTester tester, String key) async {
    final Finder f = find.byKey(Key(key));
    await tester.ensureVisible(f);
    await tester.tap(f);
    await tester.pumpAndSettle();
  }

  Future<void> pickOption(
    WidgetTester tester,
    String fieldKey,
    String label,
  ) async {
    await tapKey(tester, fieldKey);
    await tester.tap(find.text(label).last);
    await tester.pumpAndSettle();
  }

  TextField textField(WidgetTester tester, String key) =>
      tester.widget<TextField>(
        find.descendant(
          of: find.byKey(Key(key)),
          matching: find.byType(TextField),
        ),
      );

  FilledButton saveButton(WidgetTester tester, String key) =>
      tester.widget<FilledButton>(find.byKey(Key(key)));

  Future<void> menu(WidgetTester tester, String key, String item) async {
    await tester.tap(find.byKey(Key(key)));
    await tester.pumpAndSettle();
    await tester.tap(find.text(item));
    await tester.pumpAndSettle();
  }

  group('years', () {
    testWidgets('list with current marker and status; admin controls', (
      WidgetTester tester,
    ) async {
      await pump(tester);

      expect(find.byKey(const Key('year-tile-1')), findsOneWidget);
      expect(find.text('2026-27'), findsOneWidget);
      expect(find.text('1 Apr 2026 to 31 Mar 2027'), findsOneWidget);
      expect(find.byKey(const Key('year-current-1')), findsOneWidget);
      expect(find.byKey(const Key('year-current-2')), findsNothing);
      expect(find.text(Strings.statusPlanned), findsOneWidget);
      expect(find.text(Strings.statusArchived), findsOneWidget);
      expect(find.byKey(const Key('add-year')), findsOneWidget);
      expect(find.byKey(const Key('year-menu-1')), findsOneWidget);
      expect(find.byKey(const Key('year-menu-2')), findsOneWidget);
      // An archived year is read-only: no menu.
      expect(find.byKey(const Key('year-menu-3')), findsNothing);
    });

    testWidgets('Principal (ADR-031): subject controls only, no year, grade or '
        'section controls', (WidgetTester tester) async {
      await pump(tester, canManage: false, canManageSubjects: true);
      expect(find.byKey(const Key('add-year')), findsNothing);
      expect(find.byKey(const Key('year-menu-1')), findsNothing);
      await openTab(tester, 'tab-grades');
      expect(find.byKey(const Key('add-grade')), findsNothing);
      expect(find.byKey(const Key('grade-menu-21')), findsNothing);
      await openTab(tester, 'tab-sections');
      expect(find.byKey(const Key('add-section')), findsNothing);
      expect(find.byKey(const Key('section-menu-31')), findsNothing);
      await openTab(tester, 'tab-subjects');
      expect(find.byKey(const Key('add-subject')), findsOneWidget);
      expect(find.byKey(const Key('subject-menu-41')), findsOneWidget);
    });

    testWidgets('no write controls without the manager role', (
      WidgetTester tester,
    ) async {
      await pump(tester, canManage: false);
      expect(find.byKey(const Key('year-tile-1')), findsOneWidget);
      expect(find.byKey(const Key('add-year')), findsNothing);
      expect(find.byKey(const Key('year-menu-1')), findsNothing);
      for (final (String, String) t in <(String, String)>[
        ('tab-grades', 'add-grade'),
        ('tab-sections', 'add-section'),
        ('tab-subjects', 'add-subject'),
      ]) {
        await openTab(tester, t.$1);
        expect(find.byKey(Key(t.$2)), findsNothing, reason: t.$2);
      }
      expect(find.byKey(const Key('section-menu-31')), findsNothing);
    });

    testWidgets('the current year offers Edit only; a planned year offers '
        'Set as current and Archive', (WidgetTester tester) async {
      await pump(tester);
      await tester.tap(find.byKey(const Key('year-menu-1')));
      await tester.pumpAndSettle();
      expect(find.text(Strings.edit), findsOneWidget);
      expect(find.text(Strings.setCurrent), findsNothing);
      expect(find.text(Strings.archive), findsNothing);
      await tester.tapAt(Offset.zero);
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('year-menu-2')));
      await tester.pumpAndSettle();
      expect(find.text(Strings.setCurrent), findsOneWidget);
      expect(find.text(Strings.archive), findsOneWidget);
    });

    testWidgets('set as current sends the version; the marker moves', (
      WidgetTester tester,
    ) async {
      await pump(tester);
      await menu(tester, 'year-menu-2', Strings.setCurrent);

      expect(repo.currentCommands.single, (2, 1));
      expect(find.byKey(const Key('year-current-2')), findsOneWidget);
      expect(find.byKey(const Key('year-current-1')), findsNothing);
    });

    testWidgets('archive asks first; cancel sends nothing, confirm archives', (
      WidgetTester tester,
    ) async {
      await pump(tester);
      await menu(tester, 'year-menu-2', Strings.archive);
      expect(find.text(Strings.archiveYearTitle), findsOneWidget);
      await tester.tap(find.byKey(const Key('confirm-cancel')));
      await tester.pumpAndSettle();
      expect(repo.archiveYearCommands, isEmpty);

      await menu(tester, 'year-menu-2', Strings.archive);
      await tester.tap(find.byKey(const Key('confirm-archive')));
      await tester.pumpAndSettle();
      expect(repo.archiveYearCommands.single, (2, 1));
      expect(find.byKey(const Key('year-menu-2')), findsNothing);
    });

    testWidgets('a state conflict shows a client string, never the detail', (
      WidgetTester tester,
    ) async {
      await pump(tester);
      repo.writeFailure = const ApiFailure(
        ApiFailureKind.stateConflict,
        code: 'ACADEMIC_YEAR_STATE_CONFLICT',
        detail: 'SERVER DETAIL: rule 9',
      );
      await menu(tester, 'year-menu-2', Strings.setCurrent);
      expect(find.text(Strings.errYearSetCurrentConflict), findsOneWidget);
      expect(find.textContaining('SERVER DETAIL'), findsNothing);
    });

    testWidgets('a stale version offers Reload, which re-reads the lists', (
      WidgetTester tester,
    ) async {
      await pump(tester);
      repo.writeFailure = const ApiFailure(ApiFailureKind.versionConflict);
      await menu(tester, 'year-menu-2', Strings.setCurrent);
      expect(find.text(Strings.errVersionConflict), findsOneWidget);
      final int lists = repo.yearLists;
      await tester.tap(find.widgetWithText(SnackBarAction, Strings.reload));
      await tester.pumpAndSettle();
      expect(repo.yearLists, lists + 1);
    });

    testWidgets('load error with retry; empty state', (
      WidgetTester tester,
    ) async {
      repo.listFailure = const ApiFailure(ApiFailureKind.network);
      await pump(tester);
      expect(find.byKey(const Key('years-error')), findsOneWidget);
      expect(find.text(Strings.errNetwork), findsOneWidget);
      repo.years = <AcademicYear>[];
      await tester.tap(find.text(Strings.tryAgain));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('years-empty')), findsOneWidget);
    });

    testWidgets('add year: required errors, date picker, create', (
      WidgetTester tester,
    ) async {
      await pump(tester);
      await tapKey(tester, 'add-year');
      expect(find.text(Strings.addYear), findsWidgets);
      expect(saveButton(tester, 'year-save').onPressed, isNull);

      await type(tester, 'year-field-name', '2028-29');
      await tapKey(tester, 'year-save');
      expect(repo.yearCreates, isEmpty);
      expect(find.text(Strings.errRequired), findsNWidgets(2));

      await type(tester, 'year-field-startsOn', '2028-04-01');
      // The end date comes from the picker.
      await tapKey(tester, 'year-pick-endsOn');
      expect(find.byType(DatePickerDialog), findsOneWidget);
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
      await type(tester, 'year-field-endsOn', '2028-04-01');
      expect(find.text(Strings.errEndsAfterStart), findsOneWidget);
      await type(tester, 'year-field-endsOn', '2029-03-31');
      await tapKey(tester, 'year-save');

      expect(repo.yearCreates.single.name, '2028-29');
      expect(repo.yearCreates.single.startsOn, Date(2028, 4, 1));
      expect(repo.yearCreates.single.endsOn, Date(2029, 3, 31));
      expect(find.byKey(const Key('year-field-name')), findsNothing);
      expect(find.text(Strings.saved), findsOneWidget);
      expect(find.text('2028-29'), findsOneWidget);
    });

    testWidgets('the picker fills the date field', (WidgetTester tester) async {
      await pump(tester);
      await tapKey(tester, 'add-year');
      await type(tester, 'year-field-startsOn', '2028-04-10');
      await tapKey(tester, 'year-pick-startsOn');
      expect(find.byType(DatePickerDialog), findsOneWidget);
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
      expect(
        textField(tester, 'year-field-startsOn').controller!.text,
        '2028-04-10',
      );
    });

    testWidgets('ACADEMIC_YEAR_OVERLAP and DUPLICATE_NAME show field errors', (
      WidgetTester tester,
    ) async {
      await pump(tester);
      await tapKey(tester, 'add-year');
      await type(tester, 'year-field-name', '2026-27');
      await type(tester, 'year-field-startsOn', '2026-05-01');
      await type(tester, 'year-field-endsOn', '2027-02-01');

      repo.writeFailure = const ApiFailure(
        ApiFailureKind.academicYearOverlap,
        code: 'ACADEMIC_YEAR_OVERLAP',
        detail: 'SERVER DETAIL',
      );
      await tapKey(tester, 'year-save');
      expect(find.text(Strings.errYearOverlapField), findsNWidgets(2));
      expect(find.byKey(const Key('form-message')), findsOneWidget);
      expect(find.text(Strings.errYearOverlap), findsOneWidget);
      expect(find.textContaining('SERVER DETAIL'), findsNothing);

      repo.writeFailure = const ApiFailure(ApiFailureKind.duplicateName);
      await tapKey(tester, 'year-save');
      expect(find.text(Strings.errDuplicateName), findsWidgets);
    });

    testWidgets('edit year: only changed fields; VERSION_CONFLICT -> Reload', (
      WidgetTester tester,
    ) async {
      await pump(tester);
      await menu(tester, 'year-menu-2', Strings.edit);
      expect(find.text(Strings.editYear), findsOneWidget);
      expect(saveButton(tester, 'year-save').onPressed, isNull);

      await type(tester, 'year-field-name', '2027-28 B');
      repo.writeFailure = const ApiFailure(ApiFailureKind.versionConflict);
      await tapKey(tester, 'year-save');
      expect(find.text(Strings.errVersionConflict), findsOneWidget);
      expect(find.byKey(const Key('form-reload')), findsOneWidget);

      await tapKey(tester, 'form-reload');
      expect(find.byKey(const Key('form-message')), findsNothing);
      expect(saveButton(tester, 'year-save').onPressed, isNull);

      await type(tester, 'year-field-name', '2027-28 C');
      await tapKey(tester, 'year-save');
      expect(repo.yearPatches.last.$2.name, '2027-28 C');
      expect(repo.yearPatches.last.$2.startsOn, isNull);
    });
  });

  group('grades', () {
    testWidgets('ordered list with codes and status; read-only view', (
      WidgetTester tester,
    ) async {
      await pump(tester, canManage: false);
      await openTab(tester, 'tab-grades');
      expect(find.text('Class 1'), findsOneWidget);
      expect(find.text(Strings.gradeSubtitle('1', 1)), findsOneWidget);
      expect(find.text(Strings.gradeSubtitle('2', 2)), findsOneWidget);
      expect(find.text(Strings.statusInactive), findsOneWidget);
      expect(find.byKey(const Key('grade-menu-21')), findsNothing);
      expect(
        tester.getTopLeft(find.byKey(const Key('grade-tile-21'))).dy,
        lessThan(tester.getTopLeft(find.byKey(const Key('grade-tile-22'))).dy),
      );
    });

    testWidgets('activate and deactivate send the status with the version', (
      WidgetTester tester,
    ) async {
      await pump(tester);
      await openTab(tester, 'tab-grades');
      await menu(tester, 'grade-menu-21', Strings.deactivate);
      expect(repo.gradePatches.single.$2.status, GradeLevelStatus.INACTIVE);
      expect(repo.gradePatches.single.$2.version, 1);

      await menu(tester, 'grade-menu-22', Strings.reactivate);
      expect(repo.gradePatches.last.$2.status, GradeLevelStatus.ACTIVE);
      expect(repo.gradeLists, 3);
    });

    testWidgets('add grade: code rules, DUPLICATE_CODE then created', (
      WidgetTester tester,
    ) async {
      await pump(tester);
      await openTab(tester, 'tab-grades');
      await tapKey(tester, 'add-grade');

      await type(tester, 'grade-field-code', 'nur');
      // Typed text is upper-cased as it is entered.
      expect(textField(tester, 'grade-field-code').controller!.text, 'NUR');
      await type(tester, 'grade-field-name', 'Nursery');
      await type(tester, 'grade-field-displayOrder', '1000');
      await tapKey(tester, 'grade-save');
      expect(find.text(Strings.errDisplayOrder), findsOneWidget);
      expect(repo.gradeCreates, isEmpty);

      await type(tester, 'grade-field-displayOrder', '0');
      repo.writeFailure = const ApiFailure(ApiFailureKind.duplicateCode);
      await tapKey(tester, 'grade-save');
      expect(find.text(Strings.errDuplicateCode), findsWidgets);

      await tapKey(tester, 'grade-save');
      expect(repo.gradeCreates.last.code, 'NUR');
      expect(repo.gradeCreates.last.displayOrder, 0);
      expect(find.text('Nursery'), findsOneWidget);
    });

    testWidgets('edit grade: code read-only; DUPLICATE_DISPLAY_ORDER on the '
        'order', (WidgetTester tester) async {
      await pump(tester);
      await openTab(tester, 'tab-grades');
      await menu(tester, 'grade-menu-21', Strings.edit);
      expect(textField(tester, 'grade-field-code').readOnly, isTrue);
      await type(tester, 'grade-field-displayOrder', '2');
      repo.writeFailure = const ApiFailure(
        ApiFailureKind.duplicateDisplayOrder,
      );
      await tapKey(tester, 'grade-save');
      expect(find.text(Strings.errDuplicateDisplayOrder), findsWidgets);
      expect(repo.gradePatches.single.$2.displayOrder, 2);
      expect(repo.gradePatches.single.$2.name, isNull);
    });
  });

  group('sections', () {
    testWidgets('defaults to the current year; shows grade, campus, capacity '
        'and status', (WidgetTester tester) async {
      await pump(tester);
      await openTab(tester, 'tab-sections');

      expect(repo.sectionQueries.last, (1, null));
      expect(find.text('Class 1 · A'), findsOneWidget);
      expect(
        find.text(Strings.sectionSubtitle('Main Campus', 40)),
        findsOneWidget,
      );
      expect(
        find.text(Strings.sectionSubtitle('Main Campus', null)),
        findsOneWidget,
      );
      expect(find.byKey(const Key('add-section')), findsOneWidget);
    });

    testWidgets('the year and grade filters are sent to the server', (
      WidgetTester tester,
    ) async {
      await pump(tester);
      await openTab(tester, 'tab-sections');

      await tester.tap(find.byKey(const Key('section-filter-year')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('section-year-option-2')).last);
      await tester.pumpAndSettle();
      expect(repo.sectionQueries.last, (2, null));

      await tester.tap(find.byKey(const Key('section-filter-grade')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('section-grade-option-21')).last);
      await tester.pumpAndSettle();
      expect(repo.sectionQueries.last, (2, 21));
    });

    testWidgets('empty list; error with retry', (WidgetTester tester) async {
      repo.sections = <Section>[];
      await pump(tester);
      await openTab(tester, 'tab-sections');
      expect(find.byKey(const Key('sections-empty')), findsOneWidget);

      // Changing the grade filter reloads from the server, which fails.
      repo.listFailure = const ApiFailure(ApiFailureKind.permissionDenied);
      await tester.tap(find.byKey(const Key('section-filter-grade')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('section-grade-option-21')).last);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('sections-error')), findsOneWidget);
      expect(find.text(Strings.errPermissionDenied), findsOneWidget);

      repo.sections = <Section>[sectionOf(sectionJson())];
      await tester.tap(find.text(Strings.tryAgain));
      await tester.pumpAndSettle();
      expect(find.text('Class 1 · A'), findsOneWidget);
      expect(repo.sectionQueries.last, (1, 21));
    });

    testWidgets('add section: campus chooser lists active campuses; created', (
      WidgetTester tester,
    ) async {
      await pump(tester);
      await openTab(tester, 'tab-sections');
      await tapKey(tester, 'add-section');

      // The shown year is preselected; Save waits for a change.
      expect(find.text('2026-27'), findsWidgets);
      expect(saveButton(tester, 'section-save').onPressed, isNull);
      await type(tester, 'section-field-name', 'C');
      await tapKey(tester, 'section-save');
      expect(find.text(Strings.errRequired), findsWidgets);
      expect(repo.sectionCreates, isEmpty);

      await pickOption(tester, 'section-field-gradeLevelId', 'Class 1');
      await tapKey(tester, 'section-field-campusId');
      expect(find.text('Annex Campus'), findsOneWidget);
      expect(find.text('Closed Campus'), findsNothing);
      await tester.tap(find.text('Annex Campus'));
      await tester.pumpAndSettle();
      await type(tester, 'section-field-name', 'C');
      await type(tester, 'section-field-capacity', '35');
      await tapKey(tester, 'section-save');

      final SectionCreate created = repo.sectionCreates.single;
      expect(created.academicYearId, 1);
      expect(created.gradeLevelId, 21);
      expect(created.campusId, 11);
      expect(created.name, 'C');
      expect(created.capacity, 35);
      expect(find.text(Strings.saved), findsOneWidget);
    });

    testWidgets('SECTION_STATE_CONFLICT on the grade and DUPLICATE_NAME', (
      WidgetTester tester,
    ) async {
      await pump(tester);
      await openTab(tester, 'tab-sections');
      await tapKey(tester, 'add-section');
      await pickOption(tester, 'section-field-gradeLevelId', 'Class 1');
      await pickOption(tester, 'section-field-campusId', 'Main Campus');
      await type(tester, 'section-field-name', 'A');

      repo.writeFailure = const ApiFailure(ApiFailureKind.duplicateName);
      await tapKey(tester, 'section-save');
      expect(find.text(Strings.errDuplicateName), findsWidgets);

      repo.writeFailure = const ApiFailure(
        ApiFailureKind.stateConflict,
        code: 'SECTION_STATE_CONFLICT',
        fieldErrors: <String, String>{'gradeLevelId': 'server text'},
      );
      await tapKey(tester, 'section-save');
      expect(find.text(Strings.errSectionGradeInactive), findsOneWidget);
      expect(find.text('server text'), findsNothing);
    });

    testWidgets('edit section: year and grade are read-only; clearing the '
        'capacity sends 0', (WidgetTester tester) async {
      await pump(tester);
      await openTab(tester, 'tab-sections');
      await menu(tester, 'section-menu-31', Strings.edit);

      final DropdownButtonFormField<String> year = tester
          .widget<DropdownButtonFormField<String>>(
            find.descendant(
              of: find.byKey(const Key('section-field-academicYearId')),
              matching: find.byType(DropdownButtonFormField<String>),
            ),
          );
      expect(year.onChanged, isNull);
      await type(tester, 'section-field-capacity', '');
      await tapKey(tester, 'section-save');
      expect(repo.sectionPatches.single.$2.capacity, 0);
      expect(repo.sectionPatches.single.$2.name, isNull);
    });

    testWidgets('archive section asks first; an archived section has no menu', (
      WidgetTester tester,
    ) async {
      await pump(tester);
      await openTab(tester, 'tab-sections');
      await menu(tester, 'section-menu-31', Strings.archive);
      expect(find.text(Strings.archiveSectionTitle), findsOneWidget);
      await tester.tap(find.byKey(const Key('confirm-archive')));
      await tester.pumpAndSettle();
      expect(repo.archiveSectionCommands.single, (31, 1));
      expect(find.byKey(const Key('section-menu-31')), findsNothing);
      expect(find.text(Strings.statusArchived), findsOneWidget);
    });

    testWidgets('SECTION_STATE_CONFLICT on archive shows a client string', (
      WidgetTester tester,
    ) async {
      await pump(tester);
      await openTab(tester, 'tab-sections');
      repo.writeFailure = const ApiFailure(
        ApiFailureKind.stateConflict,
        detail: 'SERVER DETAIL',
      );
      await menu(tester, 'section-menu-31', Strings.archive);
      await tester.tap(find.byKey(const Key('confirm-archive')));
      await tester.pumpAndSettle();
      expect(find.text(Strings.errSectionStateConflict), findsOneWidget);
      expect(find.textContaining('SERVER DETAIL'), findsNothing);
    });
  });

  group('subjects', () {
    testWidgets('list with description and status; read-only view', (
      WidgetTester tester,
    ) async {
      await pump(tester, canManage: false);
      await openTab(tester, 'tab-subjects');
      expect(find.text('English'), findsOneWidget);
      expect(find.text('ENG · Language'), findsOneWidget);
      expect(find.text('HIN'), findsOneWidget);
      expect(find.text(Strings.statusInactive), findsOneWidget);
      expect(find.byKey(const Key('add-subject')), findsNothing);
      expect(find.byKey(const Key('subject-menu-41')), findsNothing);
    });

    testWidgets('activate and deactivate', (WidgetTester tester) async {
      await pump(tester);
      await openTab(tester, 'tab-subjects');
      await menu(tester, 'subject-menu-42', Strings.reactivate);
      expect(repo.subjectPatches.single.$2.status, SubjectStatus.ACTIVE);
      await menu(tester, 'subject-menu-41', Strings.deactivate);
      expect(repo.subjectPatches.last.$2.status, SubjectStatus.INACTIVE);
    });

    testWidgets('add subject: validation, DUPLICATE_CODE, created', (
      WidgetTester tester,
    ) async {
      await pump(tester);
      await openTab(tester, 'tab-subjects');
      await tapKey(tester, 'add-subject');
      await type(tester, 'subject-field-code', 'art');
      await type(tester, 'subject-field-name', 'Art');
      await type(tester, 'subject-field-description', ' padded');
      await tapKey(tester, 'subject-save');
      expect(find.text(Strings.errEdgeSpaces), findsOneWidget);
      expect(repo.subjectCreates, isEmpty);

      await type(tester, 'subject-field-description', 'Drawing');
      repo.writeFailure = const ApiFailure(ApiFailureKind.duplicateCode);
      await tapKey(tester, 'subject-save');
      expect(find.text(Strings.errDuplicateCode), findsWidgets);

      await tapKey(tester, 'subject-save');
      expect(repo.subjectCreates.last.code, 'ART');
      expect(repo.subjectCreates.last.description, 'Drawing');
      expect(find.text('Art'), findsOneWidget);
    });

    testWidgets('edit subject: code read-only; description cleared as ""', (
      WidgetTester tester,
    ) async {
      await pump(tester);
      await openTab(tester, 'tab-subjects');
      await menu(tester, 'subject-menu-41', Strings.edit);
      expect(textField(tester, 'subject-field-code').readOnly, isTrue);
      await type(tester, 'subject-field-description', '');
      await tapKey(tester, 'subject-save');
      expect(repo.subjectPatches.single.$2.description, '');
      expect(repo.subjectPatches.single.$2.name, isNull);
    });
  });

  testWidgets('narrow screens: full-screen form dialog opens and closes', (
    WidgetTester tester,
  ) async {
    await pump(tester, size: const Size(400, 800));
    await tapKey(tester, 'add-year');
    expect(find.byType(Dialog), findsOneWidget);
    await tapKey(tester, 'form-cancel');
    expect(find.byKey(const Key('year-field-name')), findsNothing);
  });

  test('field keys used by the dialogs exist on the form models', () {
    expect(YearFields.name, 'name');
    expect(SectionFields.academicYearId, 'academicYearId');
  });
}
