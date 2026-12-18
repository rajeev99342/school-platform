import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_api_client/school_api_client.dart';

import '../../../../core/errors/api_failure.dart';
import '../../../../core/l10n/strings.dart';
import '../../../../shared/forms/edit_form_state.dart';
import '../../data/academic_structure_repository.dart';
import '../../domain/academic_forms.dart';
import 'academic_structure_view_model.dart';

@immutable
class AcademicEditState<T> {
  const AcademicEditState({
    required this.original,
    required this.form,
    required this.initialValues,
    required this.dirty,
  });

  /// The item being edited, or null when adding one.
  final T? original;
  final EditFormState form;

  /// The values the form opened with (an add form is "dirty" once they
  /// differ).
  final Map<String, String> initialValues;

  /// Something differs from the original (or from the blank add form).
  final bool dirty;

  bool get creating => original == null;

  bool get canSave => dirty && !form.saving;

  AcademicEditState<T> withForm(EditFormState next, {bool? dirty}) =>
      AcademicEditState<T>(
        original: original,
        form: next,
        initialValues: initialValues,
        dirty: dirty ?? this.dirty,
      );
}

/// The add and edit form of one academic-structure item. Sends only the
/// changed fields with the version last read (merge patch). Subclasses
/// supply the form rules and the request.
abstract class AcademicEditViewModel<T extends Object>
    extends Notifier<AcademicEditState<T>> {
  AcademicEditViewModel(this.initial);

  final T? initial;

  /// Form text of [item] (a blank or prefilled add form when null).
  Map<String, String> formValues(T? item);

  Map<String, String> validate(
    Map<String, String> values, {
    required bool creating,
  });

  /// Whether the edit of [original] changed anything (a patch exists).
  bool hasPatch(T original, Map<String, String> values);

  /// Sends the create or the patch; null when there is nothing to send.
  Future<T>? send(
    AcademicStructureRepository repository,
    T? original,
    Map<String, String> values,
  );

  /// Re-reads the affected lists; returns the latest copy of [item].
  Future<T?> reloadLatest(T item);

  /// Reloads the list the saved item belongs to.
  Future<void> reloadList();

  /// Client message for a state conflict on this form.
  String stateConflictMessage(ApiFailure failure) => Strings.errStateConflict;

  /// Field errors for a failure the server answered with a duplicate or
  /// state problem (fixed client strings, never the server's `detail`).
  Map<String, String> failureFields(ApiFailure failure) {
    switch (failure.kind) {
      case ApiFailureKind.duplicateCode:
        return <String, String>{'code': Strings.errDuplicateCode};
      case ApiFailureKind.duplicateName:
        return <String, String>{'name': Strings.errDuplicateName};
      case ApiFailureKind.duplicateDisplayOrder:
        return <String, String>{
          'displayOrder': Strings.errDuplicateDisplayOrder,
        };
      case ApiFailureKind.academicYearOverlap:
        return <String, String>{
          YearFields.startsOn: Strings.errYearOverlapField,
          YearFields.endsOn: Strings.errYearOverlapField,
        };
      case ApiFailureKind.stateConflict:
        return stateConflictFields(failure);
      default:
        return failure.fieldErrors;
    }
  }

  Map<String, String> stateConflictFields(ApiFailure failure) =>
      const <String, String>{};

  @override
  AcademicEditState<T> build() {
    final Map<String, String> values = formValues(initial);
    return AcademicEditState<T>(
      original: initial,
      form: EditFormState(values: values),
      initialValues: values,
      dirty: false,
    );
  }

  bool _dirty(Map<String, String> values) {
    final T? original = state.original;
    return original == null
        ? !mapEquals(values, state.initialValues)
        : hasPatch(original, values);
  }

  Map<String, String> _validate(Map<String, String> values) =>
      validate(values, creating: state.creating);

  void change(String field, String value) {
    final EditFormState next = state.form.changed(field, value, _validate);
    state = state.withForm(next, dirty: _dirty(next.values));
  }

  Future<void> save() async {
    if (state.form.saving) {
      return;
    }
    final Map<String, String> errors = _validate(state.form.values);
    state = state.withForm(
      state.form.copyWith(
        submitted: true,
        clientErrors: errors,
        failure: () => null,
      ),
    );
    if (errors.isNotEmpty) {
      return;
    }
    final Future<T>? request = send(
      ref.read(academicStructureRepositoryProvider),
      state.original,
      state.form.values,
    );
    if (request == null) {
      return;
    }
    state = state.withForm(state.form.copyWith(saving: true));
    try {
      await request;
    } on ApiFailure catch (failure) {
      if (ref.mounted) {
        state = state.withForm(_failed(failure));
      }
      return;
    }
    if (!ref.mounted) {
      return;
    }
    await reloadList();
    if (ref.mounted) {
      state = state.withForm(state.form.copyWith(saving: false, done: true));
    }
  }

  /// After a conflict: re-reads the list and restarts the form from the
  /// latest copy of the item (local edits are dropped).
  Future<void> reload() async {
    final T? item = state.original;
    if (item == null) {
      return;
    }
    state = state.withForm(state.form.copyWith(saving: true));
    final T? latest;
    try {
      latest = await reloadLatest(item);
    } on Object catch (error) {
      if (ref.mounted) {
        state = state.withForm(state.form.failed(ApiFailure.from(error)));
      }
      return;
    }
    if (!ref.mounted) {
      return;
    }
    if (latest == null) {
      state = state.withForm(
        state.form.failed(const ApiFailure(ApiFailureKind.notFound)),
      );
      return;
    }
    final Map<String, String> values = formValues(latest);
    state = AcademicEditState<T>(
      original: latest,
      form: EditFormState(values: values),
      initialValues: values,
      dirty: false,
    );
  }

  EditFormState _failed(ApiFailure failure) {
    final bool state409 = failure.kind == ApiFailureKind.stateConflict;
    return state.form.failed(
      failure,
      fields: failureFields(failure),
      message: state409 ? stateConflictMessage(failure) : null,
    );
  }
}

// Academic years

class YearEditViewModel extends AcademicEditViewModel<AcademicYear> {
  YearEditViewModel(super.initial);

  @override
  Map<String, String> formValues(AcademicYear? item) => yearFormValues(item);

  @override
  Map<String, String> validate(
    Map<String, String> values, {
    required bool creating,
  }) => validateYear(values);

  @override
  bool hasPatch(AcademicYear original, Map<String, String> values) =>
      yearPatch(original, values) != null;

  @override
  Future<AcademicYear>? send(
    AcademicStructureRepository repository,
    AcademicYear? original,
    Map<String, String> values,
  ) {
    if (original == null) {
      return repository.createYear(yearCreate(values));
    }
    final AcademicYearPatch? patch = yearPatch(original, values);
    return patch == null ? null : repository.updateYear(original.id, patch);
  }

  @override
  Future<void> reloadList() =>
      ref.read(academicYearListProvider.notifier).reload();

  @override
  Future<AcademicYear?> reloadLatest(AcademicYear item) async {
    await reloadList();
    final List<AcademicYear> list = await ref.read(
      academicYearListProvider.future,
    );
    return list.where((AcademicYear y) => y.id == item.id).firstOrNull;
  }

  @override
  String stateConflictMessage(ApiFailure failure) =>
      Strings.errYearStateConflict;
}

final yearEditViewModelProvider = NotifierProvider.autoDispose
    .family<YearEditViewModel, AcademicEditState<AcademicYear>, AcademicYear?>(
      YearEditViewModel.new,
    );

// Grade levels

class GradeEditViewModel extends AcademicEditViewModel<GradeLevel> {
  GradeEditViewModel(super.initial);

  @override
  Map<String, String> formValues(GradeLevel? item) => gradeFormValues(item);

  @override
  Map<String, String> validate(
    Map<String, String> values, {
    required bool creating,
  }) => validateGrade(values, creating: creating);

  @override
  bool hasPatch(GradeLevel original, Map<String, String> values) =>
      gradePatch(original, values) != null;

  @override
  Future<GradeLevel>? send(
    AcademicStructureRepository repository,
    GradeLevel? original,
    Map<String, String> values,
  ) {
    if (original == null) {
      return repository.createGrade(gradeCreate(values));
    }
    final GradeLevelPatch? patch = gradePatch(original, values);
    return patch == null ? null : repository.updateGrade(original.id, patch);
  }

  @override
  Future<void> reloadList() async {
    await ref.read(gradeListProvider.notifier).reload();
    // Sections show the grade names.
    ref.invalidate(sectionListProvider);
  }

  @override
  Future<GradeLevel?> reloadLatest(GradeLevel item) async {
    await reloadList();
    final List<GradeLevel> list = await ref.read(gradeListProvider.future);
    return list.where((GradeLevel g) => g.id == item.id).firstOrNull;
  }
}

final gradeEditViewModelProvider = NotifierProvider.autoDispose
    .family<GradeEditViewModel, AcademicEditState<GradeLevel>, GradeLevel?>(
      GradeEditViewModel.new,
    );

// Sections

/// The add-section form prefills the year shown in the list and, when a
/// grade filter is active, that grade.
class SectionEditViewModel extends AcademicEditViewModel<Section> {
  SectionEditViewModel(super.initial);

  @override
  Map<String, String> formValues(Section? item) {
    if (item != null) {
      return sectionFormValues(item);
    }
    final int? yearId = ref.read(sectionYearIdProvider);
    final int? gradeId = ref.read(sectionFilterProvider).gradeId;
    return sectionFormValues(
      null,
      academicYearId: yearId,
      gradeLevelId: gradeId,
    );
  }

  @override
  Map<String, String> validate(
    Map<String, String> values, {
    required bool creating,
  }) => validateSection(values, creating: creating);

  @override
  bool hasPatch(Section original, Map<String, String> values) =>
      sectionPatch(original, values) != null;

  @override
  Future<Section>? send(
    AcademicStructureRepository repository,
    Section? original,
    Map<String, String> values,
  ) {
    if (original == null) {
      return repository.createSection(sectionCreate(values));
    }
    final SectionPatch? patch = sectionPatch(original, values);
    return patch == null ? null : repository.updateSection(original.id, patch);
  }

  @override
  Future<void> reloadList() => ref.read(sectionListProvider.notifier).reload();

  @override
  Future<Section?> reloadLatest(Section item) async {
    await reloadList();
    final List<Section> list = await ref.read(sectionListProvider.future);
    return list.where((Section s) => s.id == item.id).firstOrNull;
  }

  @override
  String stateConflictMessage(ApiFailure failure) {
    if (failure.fieldErrors.isNotEmpty) {
      return Strings.errValidation;
    }
    return Strings.errSectionStateConflict;
  }

  /// A conflict naming the year, grade or campus field shows its own
  /// message under that field.
  @override
  Map<String, String> stateConflictFields(ApiFailure failure) =>
      <String, String>{
        if (failure.fieldErrors.containsKey(SectionFields.academicYearId))
          SectionFields.academicYearId: Strings.errSectionYearInactive,
        if (failure.fieldErrors.containsKey(SectionFields.gradeLevelId))
          SectionFields.gradeLevelId: Strings.errSectionGradeInactive,
        if (failure.fieldErrors.containsKey(SectionFields.campusId))
          SectionFields.campusId: Strings.errSectionCampusInactive,
      };
}

final sectionEditViewModelProvider = NotifierProvider.autoDispose
    .family<SectionEditViewModel, AcademicEditState<Section>, Section?>(
      SectionEditViewModel.new,
    );

// Subjects

class SubjectEditViewModel extends AcademicEditViewModel<Subject> {
  SubjectEditViewModel(super.initial);

  @override
  Map<String, String> formValues(Subject? item) => subjectFormValues(item);

  @override
  Map<String, String> validate(
    Map<String, String> values, {
    required bool creating,
  }) => validateSubject(values, creating: creating);

  @override
  bool hasPatch(Subject original, Map<String, String> values) =>
      subjectPatch(original, values) != null;

  @override
  Future<Subject>? send(
    AcademicStructureRepository repository,
    Subject? original,
    Map<String, String> values,
  ) {
    if (original == null) {
      return repository.createSubject(subjectCreate(values));
    }
    final SubjectPatch? patch = subjectPatch(original, values);
    return patch == null ? null : repository.updateSubject(original.id, patch);
  }

  @override
  Future<void> reloadList() => ref.read(subjectListProvider.notifier).reload();

  @override
  Future<Subject?> reloadLatest(Subject item) async {
    await reloadList();
    final List<Subject> list = await ref.read(subjectListProvider.future);
    return list.where((Subject s) => s.id == item.id).firstOrNull;
  }
}

final subjectEditViewModelProvider = NotifierProvider.autoDispose
    .family<SubjectEditViewModel, AcademicEditState<Subject>, Subject?>(
      SubjectEditViewModel.new,
    );
