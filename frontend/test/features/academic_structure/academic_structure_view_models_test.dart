import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:school_api_client/school_api_client.dart';
import 'package:school_platform/core/errors/api_failure.dart';
import 'package:school_platform/core/l10n/strings.dart';
import 'package:school_platform/core/tenancy/active_role_controller.dart';
import 'package:school_platform/core/tenancy/active_school_controller.dart';
import 'package:school_platform/features/academic_structure/data/academic_structure_repository.dart';
import 'package:school_platform/features/academic_structure/domain/academic_forms.dart';
import 'package:school_platform/features/academic_structure/presentation/view_models/academic_edit_view_model.dart';
import 'package:school_platform/features/academic_structure/presentation/view_models/academic_structure_view_model.dart';

import '../../support/academic_fixtures.dart';

class _FixedSchool extends ActiveSchoolController {
  @override
  int? build() => 1;
}

class _FixedRole extends ActiveRoleController {
  _FixedRole(this.role);

  final String? role;

  @override
  String? build() => role;
}

void main() {
  late FakeAcademicStructureRepository repo;
  late ProviderContainer c;

  Future<void> start({String role = 'SCHOOL_ADMIN'}) async {
    repo = FakeAcademicStructureRepository();
    c = ProviderContainer(
      retry: (_, _) => null,
      overrides: <Override>[
        academicStructureRepositoryProvider.overrideWithValue(repo),
        activeSchoolControllerProvider.overrideWith(_FixedSchool.new),
        activeRoleProvider.overrideWith(() => _FixedRole(role)),
      ],
    );
    addTearDown(c.dispose);
    c.listen(academicYearListProvider, (_, _) {});
    c.listen(gradeListProvider, (_, _) {});
    c.listen(subjectListProvider, (_, _) {});
    c.listen(sectionListProvider, (_, _) {});
    c.listen(sectionYearIdProvider, (_, _) {});
    c.listen(academicActionsProvider, (_, _) {});
    await c.read(academicYearListProvider.future);
    await c.read(sectionListProvider.future);
  }

  group('lists and permissions', () {
    test('write controls UX map (ADR-030, ADR-031)', () async {
      for (final (String, bool, bool) row in <(String, bool, bool)>[
        ('SCHOOL_ADMIN', true, true),
        ('PRINCIPAL', false, true),
        ('TEACHER', false, false),
        ('PARENT', false, false),
      ]) {
        await start(role: row.$1);
        expect(
          c.read(canManageAcademicStructureProvider),
          row.$2,
          reason: row.$1,
        );
        expect(c.read(canManageSubjectsProvider), row.$3, reason: row.$1);
      }
    });

    test('sections default to the current year; a chosen year and grade are '
        'sent to the server', () async {
      await start();
      expect(c.read(sectionYearIdProvider), 1);
      expect(repo.sectionQueries.last, (1, null));

      c.read(sectionFilterProvider.notifier).selectYear(2);
      await c.read(sectionListProvider.future);
      expect(repo.sectionQueries.last, (2, null));

      c.read(sectionFilterProvider.notifier).selectGrade(21);
      await c.read(sectionListProvider.future);
      expect(repo.sectionQueries.last, (2, 21));

      c.read(sectionFilterProvider.notifier).selectGrade(null);
      c.read(sectionFilterProvider.notifier).selectYear(null);
      await c.read(sectionListProvider.future);
      expect(repo.sectionQueries.last, (1, null));
    });

    test('a load error is kept; reload retries', () async {
      await start();
      repo.listFailure = const ApiFailure(ApiFailureKind.network);
      c.invalidate(gradeListProvider);
      await expectLater(
        c.read(gradeListProvider.future),
        throwsA(isA<ApiFailure>()),
      );
      expect(c.read(gradeListProvider).hasError, isTrue);
      await c.read(gradeListProvider.notifier).reload();
      expect(c.read(gradeListProvider).value, isNotEmpty);
    });

    test('row actions: archived and current years offer less', () async {
      await start();
      final List<AcademicYear> years = repo.years;
      expect(yearActions(years[0]), isEmpty); // current
      expect(yearActions(years[1]), <AcademicAction>[
        AcademicAction.setCurrentYear,
        AcademicAction.archiveYear,
      ]);
      expect(yearActions(years[2]), isEmpty); // archived
      expect(yearEditable(years[2]), isFalse);
      expect(
        sectionEditable(sectionOf(sectionJson(status: 'ARCHIVED'))),
        isFalse,
      );
    });
  });

  group('row actions', () {
    test('set current sends the version and reloads the years; the current '
        'marker moves', () async {
      await start();
      final int lists = repo.yearLists;
      await c
          .read(academicActionsProvider.notifier)
          .setCurrentYear(repo.years[1]);

      expect(repo.currentCommands.single, (2, 1));
      expect(repo.yearLists, lists + 1);
      final List<AcademicYear> years = c
          .read(academicYearListProvider)
          .requireValue;
      expect(years.where((AcademicYear y) => y.isCurrent).single.id, 2);
      expect(c.read(academicActionsProvider).busy, isFalse);
      // The sections list follows the new current year.
      await c.read(sectionListProvider.future);
      expect(repo.sectionQueries.last.$1, 2);
    });

    test('archive year and section send their versions', () async {
      await start();
      await c.read(academicActionsProvider.notifier).archiveYear(repo.years[1]);
      expect(repo.archiveYearCommands.single, (2, 1));

      await c
          .read(academicActionsProvider.notifier)
          .archiveSection(repo.sections[1]);
      expect(repo.archiveSectionCommands.single, (32, 2));
      expect(
        c.read(sectionListProvider).requireValue.last.status,
        SectionStatus.ARCHIVED,
      );
    });

    test('grade and subject activate and deactivate', () async {
      await start();
      final AcademicActionsController actions = c.read(
        academicActionsProvider.notifier,
      );
      await actions.setGradeStatus(repo.grades[0], GradeLevelStatus.INACTIVE);
      expect(repo.gradePatches.single.$2.status, GradeLevelStatus.INACTIVE);
      expect(repo.gradePatches.single.$2.name, isNull);
      await actions.setSubjectStatus(repo.subjects[1], SubjectStatus.ACTIVE);
      expect(repo.subjectPatches.single.$2.status, SubjectStatus.ACTIVE);
      expect(c.read(subjectListProvider).requireValue.last.isActive, isTrue);
    });

    test('state conflicts choose a client string, never the detail', () async {
      await start();
      final AcademicActionsController actions = c.read(
        academicActionsProvider.notifier,
      );
      repo.writeFailure = const ApiFailure(
        ApiFailureKind.stateConflict,
        code: 'ACADEMIC_YEAR_STATE_CONFLICT',
        detail: 'SERVER DETAIL',
      );
      await actions.archiveYear(repo.years[1]);
      expect(
        c.read(academicActionsProvider).message,
        Strings.errYearStateConflict,
      );

      repo.writeFailure = const ApiFailure(
        ApiFailureKind.stateConflict,
        detail: 'SERVER DETAIL',
      );
      await actions.archiveYear(repo.years[0]);
      expect(
        c.read(academicActionsProvider).message,
        Strings.errYearArchiveConflict,
      );

      repo.writeFailure = const ApiFailure(ApiFailureKind.stateConflict);
      await actions.setCurrentYear(repo.years[2]);
      expect(
        c.read(academicActionsProvider).message,
        Strings.errYearSetCurrentConflict,
      );

      repo.writeFailure = const ApiFailure(ApiFailureKind.stateConflict);
      await actions.archiveSection(repo.sections[0]);
      expect(
        c.read(academicActionsProvider).message,
        Strings.errSectionStateConflict,
      );
    });

    test(
      'version conflict offers a reload; reloadAll re-reads every list',
      () async {
        await start();
        repo.writeFailure = const ApiFailure(ApiFailureKind.versionConflict);
        await c
            .read(academicActionsProvider.notifier)
            .setGradeStatus(repo.grades[0], GradeLevelStatus.INACTIVE);
        final AcademicActionState s = c.read(academicActionsProvider);
        expect(s.offerReload, isTrue);
        expect(s.message, Strings.errVersionConflict);

        final int grades = repo.gradeLists;
        final int years = repo.yearLists;
        await c.read(academicActionsProvider.notifier).reloadAll();
        expect(repo.gradeLists, grades + 1);
        expect(repo.yearLists, years + 1);
        expect(c.read(academicActionsProvider).failure, isNull);
      },
    );

    test('a second action is ignored while one runs', () async {
      await start();
      final Completer<void> gate = Completer<void>();
      repo.writeGate = gate;
      final AcademicActionsController actions = c.read(
        academicActionsProvider.notifier,
      );
      final Future<void> first = actions.archiveYear(repo.years[1]);
      await Future<void>.delayed(Duration.zero);
      expect(c.read(academicActionsProvider).busyKey, 'year-2');
      await actions.setGradeStatus(repo.grades[0], GradeLevelStatus.INACTIVE);
      expect(repo.writes, <String>['archiveYear']);
      gate.complete();
      await first;
      expect(c.read(academicActionsProvider).busy, isFalse);
    });
  });

  group('edit year', () {
    Future<ProviderSubscription<AcademicEditState<AcademicYear>>> open([
      AcademicYear? year,
    ]) async {
      await start();
      return c.listen(yearEditViewModelProvider(year), (_, _) {});
    }

    test('add: Save disabled until a field changes; client errors after the '
        'first attempt', () async {
      final sub = await open();
      final vm = c.read(yearEditViewModelProvider(null).notifier);
      expect(sub.read().canSave, isFalse);
      vm.change(YearFields.name, '2028-29');
      expect(sub.read().canSave, isTrue);

      await vm.save();
      expect(repo.yearCreates, isEmpty);
      expect(
        sub.read().form.errorFor(YearFields.startsOn),
        Strings.errRequired,
      );

      vm.change(YearFields.startsOn, '2028-04-01');
      vm.change(YearFields.endsOn, '2028-04-01');
      expect(sub.read().form.errorFor(YearFields.startsOn), isNull);
      expect(
        sub.read().form.errorFor(YearFields.endsOn),
        Strings.errEndsAfterStart,
      );

      vm.change(YearFields.endsOn, '2029-03-31');
      await vm.save();
      expect(repo.yearCreates.single.name, '2028-29');
      expect(sub.read().form.done, isTrue);
      expect(repo.yearLists, 2);
    });

    test('edit: only changed fields and version are sent', () async {
      final AcademicYear year = yearOf(yearJson(version: 3));
      final sub = await open(year);
      final vm = c.read(yearEditViewModelProvider(year).notifier);
      expect(sub.read().canSave, isFalse);
      vm.change(YearFields.endsOn, '2027-04-30');
      await vm.save();
      expect(repo.yearPatches.single.$1, 1);
      expect(repo.yearPatches.single.$2.version, 3);
      expect(repo.yearPatches.single.$2.name, isNull);
      expect(repo.yearPatches.single.$2.endsOn, Date(2027, 4, 30));
    });

    test('ACADEMIC_YEAR_OVERLAP: errors on both dates; DUPLICATE_NAME on the '
        'name', () async {
      final sub = await open();
      final vm = c.read(yearEditViewModelProvider(null).notifier);
      vm.change(YearFields.name, '2026-27');
      vm.change(YearFields.startsOn, '2026-05-01');
      vm.change(YearFields.endsOn, '2027-01-01');
      repo.writeFailure = const ApiFailure(
        ApiFailureKind.academicYearOverlap,
        code: 'ACADEMIC_YEAR_OVERLAP',
        fieldErrors: <String, String>{'startsOn': 'server', 'endsOn': 'server'},
      );
      await vm.save();
      expect(sub.read().form.done, isFalse);
      expect(
        sub.read().form.errorFor(YearFields.startsOn),
        Strings.errYearOverlapField,
      );
      expect(
        sub.read().form.errorFor(YearFields.endsOn),
        Strings.errYearOverlapField,
      );
      expect(sub.read().form.formMessage, Strings.errYearOverlap);

      repo.writeFailure = const ApiFailure(ApiFailureKind.duplicateName);
      await vm.save();
      expect(
        sub.read().form.errorFor(YearFields.name),
        Strings.errDuplicateName,
      );
      // Editing the field drops its server error.
      vm.change(YearFields.name, '2026-27b');
      expect(sub.read().form.errorFor(YearFields.name), isNull);
    });

    test('ACADEMIC_YEAR_STATE_CONFLICT uses a client string', () async {
      final AcademicYear year = yearOf(yearJson());
      final sub = await open(year);
      final vm = c.read(yearEditViewModelProvider(year).notifier);
      vm.change(YearFields.name, 'Other');
      repo.writeFailure = const ApiFailure(
        ApiFailureKind.stateConflict,
        detail: 'SERVER DETAIL',
      );
      await vm.save();
      expect(sub.read().form.formMessage, Strings.errYearStateConflict);
    });

    test(
      'VERSION_CONFLICT then reload restarts from the latest copy',
      () async {
        final AcademicYear year = yearOf(yearJson());
        final sub = await open(year);
        final vm = c.read(yearEditViewModelProvider(year).notifier);
        vm.change(YearFields.name, 'Mine');
        repo.writeFailure = const ApiFailure(ApiFailureKind.versionConflict);
        await vm.save();
        expect(sub.read().form.offerReload, isTrue);

        repo.years = <AcademicYear>[
          year.rebuild(
            (AcademicYearBuilder b) => b
              ..name = 'Theirs'
              ..version = 5,
          ),
        ];
        await vm.reload();
        expect(sub.read().original!.version, 5);
        expect(sub.read().form.value(YearFields.name), 'Theirs');
        expect(sub.read().form.failure, isNull);
        expect(sub.read().canSave, isFalse);
      },
    );

    test('reload of a vanished item fails with not found', () async {
      final AcademicYear year = yearOf(yearJson(id: 99));
      final sub = await open(year);
      await c.read(yearEditViewModelProvider(year).notifier).reload();
      expect(sub.read().form.failure?.kind, ApiFailureKind.notFound);
    });
  });

  group('edit grade', () {
    test(
      'DUPLICATE_CODE and DUPLICATE_DISPLAY_ORDER map to their fields',
      () async {
        await start();
        final sub = c.listen(gradeEditViewModelProvider(null), (_, _) {});
        final vm = c.read(gradeEditViewModelProvider(null).notifier);
        vm.change(GradeFields.code, 'NUR');
        vm.change(GradeFields.name, 'Nursery');
        vm.change(GradeFields.displayOrder, '0');

        repo.writeFailure = const ApiFailure(ApiFailureKind.duplicateCode);
        await vm.save();
        expect(
          sub.read().form.errorFor(GradeFields.code),
          Strings.errDuplicateCode,
        );

        repo.writeFailure = const ApiFailure(
          ApiFailureKind.duplicateDisplayOrder,
        );
        await vm.save();
        expect(
          sub.read().form.errorFor(GradeFields.displayOrder),
          Strings.errDuplicateDisplayOrder,
        );

        await vm.save();
        expect(repo.gradeCreates.last.code, 'NUR');
        expect(sub.read().form.done, isTrue);
      },
    );
  });

  group('edit section', () {
    test('add prefills the shown year and the grade filter', () async {
      await start();
      c.read(sectionFilterProvider.notifier).selectGrade(21);
      final sub = c.listen(sectionEditViewModelProvider(null), (_, _) {});
      expect(sub.read().form.value(SectionFields.academicYearId), '1');
      expect(sub.read().form.value(SectionFields.gradeLevelId), '21');
      expect(sub.read().canSave, isFalse);
    });

    test('SECTION_STATE_CONFLICT with a field error shows it under that '
        'field', () async {
      await start();
      final sub = c.listen(sectionEditViewModelProvider(null), (_, _) {});
      final vm = c.read(sectionEditViewModelProvider(null).notifier);
      vm.change(SectionFields.gradeLevelId, '22');
      vm.change(SectionFields.campusId, '10');
      vm.change(SectionFields.name, 'C');
      repo.writeFailure = const ApiFailure(
        ApiFailureKind.stateConflict,
        code: 'SECTION_STATE_CONFLICT',
        fieldErrors: <String, String>{'gradeLevelId': 'server text'},
      );
      await vm.save();
      expect(
        sub.read().form.errorFor(SectionFields.gradeLevelId),
        Strings.errSectionGradeInactive,
      );
      expect(sub.read().form.formMessage, Strings.errValidation);
    });

    test('DUPLICATE_NAME goes to the name; a conflict without a field shows '
        'the section message', () async {
      await start();
      final section = sectionOf(sectionJson());
      final sub = c.listen(sectionEditViewModelProvider(section), (_, _) {});
      final vm = c.read(sectionEditViewModelProvider(section).notifier);
      vm.change(SectionFields.name, 'B');
      repo.writeFailure = const ApiFailure(ApiFailureKind.duplicateName);
      await vm.save();
      expect(
        sub.read().form.errorFor(SectionFields.name),
        Strings.errDuplicateName,
      );

      repo.writeFailure = const ApiFailure(ApiFailureKind.stateConflict);
      await vm.save();
      expect(sub.read().form.formMessage, Strings.errSectionStateConflict);
    });

    test('emptying the capacity sends 0 and never the year or grade', () async {
      await start();
      final section = sectionOf(sectionJson());
      c.listen(sectionEditViewModelProvider(section), (_, _) {});
      final vm = c.read(sectionEditViewModelProvider(section).notifier);
      vm.change(SectionFields.capacity, '');
      await vm.save();
      expect(repo.sectionPatches.single.$2.capacity, 0);
      expect(repo.sectionPatches.single.$2.name, isNull);
    });
  });

  group('edit subject', () {
    test(
      'add then DUPLICATE_CODE on the code; edit clears the description',
      () async {
        await start();
        final sub = c.listen(subjectEditViewModelProvider(null), (_, _) {});
        final vm = c.read(subjectEditViewModelProvider(null).notifier);
        vm.change(SubjectFields.code, 'ART');
        vm.change(SubjectFields.name, 'Art');
        repo.writeFailure = const ApiFailure(ApiFailureKind.duplicateCode);
        await vm.save();
        expect(
          sub.read().form.errorFor(SubjectFields.code),
          Strings.errDuplicateCode,
        );
        await vm.save();
        expect(repo.subjectCreates.last.code, 'ART');

        final subject = repo.subjects.first;
        c.listen(subjectEditViewModelProvider(subject), (_, _) {});
        final editVm = c.read(subjectEditViewModelProvider(subject).notifier);
        editVm.change(SubjectFields.description, '');
        await editVm.save();
        expect(repo.subjectPatches.single.$2.description, '');
      },
    );
  });

  test('Save is disabled while saving; a second save is ignored', () async {
    await start();
    final sub = c.listen(subjectEditViewModelProvider(null), (_, _) {});
    final vm = c.read(subjectEditViewModelProvider(null).notifier);
    vm.change(SubjectFields.code, 'ART');
    vm.change(SubjectFields.name, 'Art');
    final Completer<void> gate = Completer<void>();
    repo.writeGate = gate;
    final Future<void> first = vm.save();
    await Future<void>.delayed(Duration.zero);
    expect(sub.read().canSave, isFalse);
    await vm.save();
    gate.complete();
    await first;
    expect(repo.subjectCreates, hasLength(1));
  });
}
