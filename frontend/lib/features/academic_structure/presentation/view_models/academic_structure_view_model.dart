import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_api_client/school_api_client.dart';

import '../../../../core/errors/api_failure.dart';
import '../../../../core/errors/error_messages.dart';
import '../../../../core/l10n/strings.dart';
import '../../../../core/tenancy/active_role_controller.dart';
import '../../../../core/tenancy/active_school_controller.dart';
import '../../data/academic_structure_repository.dart';
import '../../domain/academic_forms.dart';

/// Roles shown the year, grade and section write controls (ADR-030:
/// `ACADEMIC_STRUCTURE_MANAGE` is held by the School Admin only). UX only: the
/// backend authorizes every request. Principal and teachers are read-only here.
const Set<String> academicStructureManagerRoles = <String>{'SCHOOL_ADMIN'};

final Provider<bool> canManageAcademicStructureProvider = Provider<bool>(
  (Ref ref) =>
      academicStructureManagerRoles.contains(ref.watch(activeRoleProvider)),
);

/// Roles shown the subject write controls (ADR-031: `SUBJECT_MANAGE` is held
/// by the School Admin and the Principal). UX only; teachers stay read-only.
const Set<String> subjectManagerRoles = <String>{'SCHOOL_ADMIN', 'PRINCIPAL'};

final Provider<bool> canManageSubjectsProvider = Provider<bool>(
  (Ref ref) => subjectManagerRoles.contains(ref.watch(activeRoleProvider)),
);

/// Base of the four list controllers: loads for the active school and
/// reloads on demand.
abstract class _ListController<T> extends AsyncNotifier<List<T>> {
  @override
  Future<List<T>> build() {
    ref.watch(activeSchoolControllerProvider);
    return load(ref.watch(academicStructureRepositoryProvider));
  }

  Future<List<T>> load(AcademicStructureRepository repository);

  Future<void> reload() async {
    ref.invalidateSelf();
    try {
      await future;
    } on Object {
      // The error is in the state.
    }
  }
}

class AcademicYearListController extends _ListController<AcademicYear> {
  @override
  Future<List<AcademicYear>> load(AcademicStructureRepository repository) =>
      repository.listYears();
}

class GradeListController extends _ListController<GradeLevel> {
  @override
  Future<List<GradeLevel>> load(AcademicStructureRepository repository) =>
      repository.listGrades();
}

class SubjectListController extends _ListController<Subject> {
  @override
  Future<List<Subject>> load(AcademicStructureRepository repository) =>
      repository.listSubjects();
}

final AsyncNotifierProvider<AcademicYearListController, List<AcademicYear>>
academicYearListProvider =
    AsyncNotifierProvider.autoDispose<
      AcademicYearListController,
      List<AcademicYear>
    >(AcademicYearListController.new);

final AsyncNotifierProvider<GradeListController, List<GradeLevel>>
gradeListProvider =
    AsyncNotifierProvider.autoDispose<GradeListController, List<GradeLevel>>(
      GradeListController.new,
    );

final AsyncNotifierProvider<SubjectListController, List<Subject>>
subjectListProvider =
    AsyncNotifierProvider.autoDispose<SubjectListController, List<Subject>>(
      SubjectListController.new,
    );

/// The year and grade chosen for the sections list. A null year follows the
/// school's current year.
@immutable
class SectionFilter {
  const SectionFilter({this.yearId, this.gradeId});

  final int? yearId;
  final int? gradeId;

  SectionFilter copyWith({int? Function()? yearId, int? Function()? gradeId}) =>
      SectionFilter(
        yearId: yearId == null ? this.yearId : yearId(),
        gradeId: gradeId == null ? this.gradeId : gradeId(),
      );
}

class SectionFilterController extends Notifier<SectionFilter> {
  @override
  SectionFilter build() {
    ref.watch(activeSchoolControllerProvider);
    return const SectionFilter();
  }

  void selectYear(int? yearId) => state = state.copyWith(yearId: () => yearId);

  void selectGrade(int? gradeId) =>
      state = state.copyWith(gradeId: () => gradeId);
}

final NotifierProvider<SectionFilterController, SectionFilter>
sectionFilterProvider =
    NotifierProvider.autoDispose<SectionFilterController, SectionFilter>(
      SectionFilterController.new,
    );

/// The current academic year of [years], if any.
AcademicYear? currentYearOf(Iterable<AcademicYear> years) =>
    years.where((AcademicYear y) => y.isCurrent).firstOrNull;

/// The year the sections list shows: the chosen one, else the current one
/// (null when the school has none; the server then applies its default).
final Provider<int?> sectionYearIdProvider = Provider.autoDispose<int?>((
  Ref ref,
) {
  final int? chosen = ref.watch(sectionFilterProvider).yearId;
  if (chosen != null) {
    return chosen;
  }
  final List<AcademicYear>? years = ref.watch(academicYearListProvider).value;
  return years == null ? null : currentYearOf(years)?.id;
});

/// The sections of the selected year (and grade), filtered by the server.
class SectionListController extends AsyncNotifier<List<Section>> {
  @override
  Future<List<Section>> build() async {
    ref.watch(activeSchoolControllerProvider);
    // The current year is known before the first request.
    await ref.watch(academicYearListProvider.future);
    final int? yearId = ref.watch(sectionYearIdProvider);
    final int? gradeId = ref.watch(sectionFilterProvider).gradeId;
    return ref
        .watch(academicStructureRepositoryProvider)
        .listSections(academicYearId: yearId, gradeLevelId: gradeId);
  }

  Future<void> reload() async {
    ref.invalidateSelf();
    try {
      await future;
    } on Object {
      // The error is in the state.
    }
  }
}

final AsyncNotifierProvider<SectionListController, List<Section>>
sectionListProvider =
    AsyncNotifierProvider.autoDispose<SectionListController, List<Section>>(
      SectionListController.new,
    );

/// Per-row actions of the lists.
enum AcademicAction {
  setCurrentYear,
  archiveYear,
  archiveSection,
  activateGrade,
  deactivateGrade,
  activateSubject,
  deactivateSubject,
}

/// What a row can offer (UX only; the server enforces the rules): an
/// archived year or section is read-only, the current year cannot be
/// archived or made current again.
List<AcademicAction> yearActions(AcademicYear y) {
  final bool archived = y.status == AcademicYearStatus.ARCHIVED;
  return <AcademicAction>[
    if (!archived && !y.isCurrent) AcademicAction.setCurrentYear,
    if (!archived && !y.isCurrent) AcademicAction.archiveYear,
  ];
}

/// Whether [year] can be edited (an archived year is read-only).
bool yearEditable(AcademicYear y) => y.status != AcademicYearStatus.ARCHIVED;

bool sectionEditable(Section s) => s.status != SectionStatus.ARCHIVED;

@immutable
class AcademicActionState {
  const AcademicActionState({this.busyKey, this.failure, this.message});

  /// Identifies the row whose action is in flight, such as `year-3`.
  final String? busyKey;
  final ApiFailure? failure;

  /// Fixed client string for [failure] (the server's `detail` is never
  /// shown, ADR-022).
  final String? message;

  bool get busy => busyKey != null;

  bool get offerReload =>
      failure?.kind == ApiFailureKind.versionConflict ||
      failure?.kind == ApiFailureKind.notFound;
}

/// Runs the row actions (set current, archive, activate and deactivate).
class AcademicActionsController extends Notifier<AcademicActionState> {
  @override
  AcademicActionState build() {
    ref.watch(activeSchoolControllerProvider);
    return const AcademicActionState();
  }

  AcademicStructureRepository get _repo =>
      ref.read(academicStructureRepositoryProvider);

  Future<void> setCurrentYear(AcademicYear y) => _run(
    'year-${y.id}',
    () => _repo.setCurrentYear(y.id, y.version),
    _reloadYears,
    Strings.errYearSetCurrentConflict,
  );

  Future<void> archiveYear(AcademicYear y) => _run(
    'year-${y.id}',
    () => _repo.archiveYear(y.id, y.version),
    _reloadYears,
    y.isCurrent ? Strings.errYearArchiveConflict : Strings.errYearStateConflict,
  );

  Future<void> archiveSection(Section s) => _run(
    'section-${s.id}',
    () => _repo.archiveSection(s.id, s.version),
    _reloadSections,
    Strings.errSectionStateConflict,
  );

  Future<void> setGradeStatus(GradeLevel g, GradeLevelStatus status) => _run(
    'grade-${g.id}',
    () => _repo.updateGrade(g.id, gradeStatusPatch(g, status)),
    () => ref.read(gradeListProvider.notifier).reload(),
    Strings.errStateConflict,
  );

  Future<void> setSubjectStatus(Subject s, SubjectStatus status) => _run(
    'subject-${s.id}',
    () => _repo.updateSubject(s.id, subjectStatusPatch(s, status)),
    () => ref.read(subjectListProvider.notifier).reload(),
    Strings.errStateConflict,
  );

  /// Reloads every list after a conflict and clears the failure.
  Future<void> reloadAll() async {
    state = const AcademicActionState();
    await Future.wait(<Future<void>>[
      ref.read(academicYearListProvider.notifier).reload(),
      ref.read(gradeListProvider.notifier).reload(),
      ref.read(subjectListProvider.notifier).reload(),
      ref.read(sectionListProvider.notifier).reload(),
    ]);
  }

  void dismiss() => state = const AcademicActionState();

  Future<void> _reloadYears() async {
    // Reloading the years also reloads the sections (they depend on them).
    await ref.read(academicYearListProvider.notifier).reload();
  }

  Future<void> _reloadSections() =>
      ref.read(sectionListProvider.notifier).reload();

  Future<void> _run(
    String key,
    Future<Object?> Function() call,
    Future<void> Function() reload,
    String stateConflictMessage,
  ) async {
    if (state.busy) {
      return;
    }
    state = AcademicActionState(busyKey: key);
    try {
      await call();
    } on ApiFailure catch (failure) {
      if (ref.mounted) {
        state = AcademicActionState(
          failure: failure,
          message: failure.kind == ApiFailureKind.stateConflict
              ? stateConflictMessage
              : apiFailureMessage(failure),
        );
      }
      return;
    }
    if (!ref.mounted) {
      return;
    }
    await reload();
    if (ref.mounted) {
      state = const AcademicActionState();
    }
  }
}

final NotifierProvider<AcademicActionsController, AcademicActionState>
academicActionsProvider =
    NotifierProvider.autoDispose<
      AcademicActionsController,
      AcademicActionState
    >(AcademicActionsController.new);
