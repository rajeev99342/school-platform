import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:school_api_client/school_api_client.dart';

import '../../../../core/l10n/strings.dart';
import '../../../../shared/forms/edit_form_state.dart';
import '../../../../shared/forms/form_dialog.dart';
import '../../../school_profile/presentation/view_models/school_profile_view_model.dart';
import '../../domain/academic_forms.dart';
import '../view_models/academic_edit_view_model.dart';
import '../view_models/academic_structure_view_model.dart';
import 'academic_form_fields.dart';

/// Opens the add-year form ([year] null) or the edit form.
Future<void> showYearDialog(BuildContext context, {AcademicYear? year}) =>
    showFormDialog<void>(context, YearDialog(year: year));

Future<void> showGradeDialog(BuildContext context, {GradeLevel? grade}) =>
    showFormDialog<void>(context, GradeDialog(grade: grade));

Future<void> showSectionDialog(BuildContext context, {Section? section}) =>
    showFormDialog<void>(context, SectionDialog(section: section));

Future<void> showSubjectDialog(BuildContext context, {Subject? subject}) =>
    showFormDialog<void>(context, SubjectDialog(subject: subject));

class YearDialog extends ConsumerWidget {
  const YearDialog({super.key, this.year});

  final AcademicYear? year;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = yearEditViewModelProvider(year);
    final AcademicEditState<AcademicYear> state = ref.watch(provider);
    final YearEditViewModel vm = ref.read(provider.notifier);
    ref.listen<bool>(
      provider.select((AcademicEditState<AcademicYear> s) => s.form.done),
      (bool? _, bool done) => closeWhenDone(context, done),
    );
    final EditFormState form = state.form;
    return FormDialogFrame(
      title: state.creating ? Strings.addYear : Strings.editYear,
      canSave: state.canSave,
      saving: form.saving,
      onSave: vm.save,
      message: form.formMessage,
      onReload: form.offerReload && !state.creating ? vm.reload : null,
      saveKey: const Key('year-save'),
      body: Column(
        key: ValueKey<int?>(state.original?.version),
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          AcademicTextField(
            key: const Key('year-field-name'),
            label: Strings.fieldYearName,
            initial: form.value(YearFields.name),
            errorText: form.errorFor(YearFields.name),
            enabled: !form.saving,
            onChanged: (String v) => vm.change(YearFields.name, v),
          ),
          const SizedBox(height: 16),
          AdaptiveFieldGrid(
            children: <Widget>[
              AcademicDateField(
                key: const Key('year-field-startsOn'),
                pickerKey: const Key('year-pick-startsOn'),
                label: Strings.fieldStartsOn,
                initial: form.value(YearFields.startsOn),
                errorText: form.errorFor(YearFields.startsOn),
                enabled: !form.saving,
                onChanged: (String v) => vm.change(YearFields.startsOn, v),
              ),
              AcademicDateField(
                key: const Key('year-field-endsOn'),
                pickerKey: const Key('year-pick-endsOn'),
                label: Strings.fieldEndsOn,
                initial: form.value(YearFields.endsOn),
                errorText: form.errorFor(YearFields.endsOn),
                enabled: !form.saving,
                onChanged: (String v) => vm.change(YearFields.endsOn, v),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class GradeDialog extends ConsumerWidget {
  const GradeDialog({super.key, this.grade});

  final GradeLevel? grade;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = gradeEditViewModelProvider(grade);
    final AcademicEditState<GradeLevel> state = ref.watch(provider);
    final GradeEditViewModel vm = ref.read(provider.notifier);
    ref.listen<bool>(
      provider.select((AcademicEditState<GradeLevel> s) => s.form.done),
      (bool? _, bool done) => closeWhenDone(context, done),
    );
    final EditFormState form = state.form;
    return FormDialogFrame(
      title: state.creating ? Strings.addGrade : Strings.editGrade,
      canSave: state.canSave,
      saving: form.saving,
      onSave: vm.save,
      message: form.formMessage,
      onReload: form.offerReload && !state.creating ? vm.reload : null,
      saveKey: const Key('grade-save'),
      body: Column(
        key: ValueKey<int?>(state.original?.version),
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          AdaptiveFieldGrid(
            children: <Widget>[
              AcademicTextField(
                key: const Key('grade-field-code'),
                label: Strings.fieldGradeCode,
                initial: form.value(GradeFields.code),
                errorText: form.errorFor(GradeFields.code),
                enabled: !form.saving,
                readOnly: !state.creating,
                upperCase: true,
                onChanged: (String v) => vm.change(GradeFields.code, v),
              ),
              AcademicTextField(
                key: const Key('grade-field-name'),
                label: Strings.fieldGradeName,
                initial: form.value(GradeFields.name),
                errorText: form.errorFor(GradeFields.name),
                enabled: !form.saving,
                onChanged: (String v) => vm.change(GradeFields.name, v),
              ),
              AcademicTextField(
                key: const Key('grade-field-displayOrder'),
                label: Strings.fieldDisplayOrder,
                initial: form.value(GradeFields.displayOrder),
                errorText: form.errorFor(GradeFields.displayOrder),
                enabled: !form.saving,
                number: true,
                onChanged: (String v) => vm.change(GradeFields.displayOrder, v),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class SectionDialog extends ConsumerWidget {
  const SectionDialog({super.key, this.section});

  final Section? section;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = sectionEditViewModelProvider(section);
    final AcademicEditState<Section> state = ref.watch(provider);
    final SectionEditViewModel vm = ref.read(provider.notifier);
    ref.listen<bool>(
      provider.select((AcademicEditState<Section> s) => s.form.done),
      (bool? _, bool done) => closeWhenDone(context, done),
    );
    final EditFormState form = state.form;
    final bool creating = state.creating;
    final List<AcademicYear> years =
        ref.watch(academicYearListProvider).value ?? const <AcademicYear>[];
    final List<GradeLevel> grades =
        ref.watch(gradeListProvider).value ?? const <GradeLevel>[];
    final List<Campus> campuses =
        ref.watch(campusListControllerProvider).value ?? const <Campus>[];
    // Choices: the chosen item is always listed (it may be archived or
    // inactive); new choices are limited to usable items.
    Map<String, String> yearOptions() => <String, String>{
      for (final AcademicYear y in years)
        if (y.status != AcademicYearStatus.ARCHIVED ||
            '${y.id}' == form.value(SectionFields.academicYearId))
          '${y.id}': y.name,
    };
    Map<String, String> gradeOptions() => <String, String>{
      for (final GradeLevel g in grades)
        if (g.status == GradeLevelStatus.ACTIVE ||
            '${g.id}' == form.value(SectionFields.gradeLevelId))
          '${g.id}': g.name,
    };
    Map<String, String> campusOptions() => <String, String>{
      for (final Campus c in campuses)
        if (c.status == CampusStatus.ACTIVE ||
            '${c.id}' == form.value(SectionFields.campusId))
          '${c.id}': c.name,
    };
    return FormDialogFrame(
      title: creating ? Strings.addSection : Strings.editSection,
      canSave: state.canSave,
      saving: form.saving,
      onSave: vm.save,
      message: form.formMessage,
      onReload: form.offerReload && !creating ? vm.reload : null,
      saveKey: const Key('section-save'),
      body: Column(
        key: ValueKey<int?>(state.original?.version),
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          AdaptiveFieldGrid(
            children: <Widget>[
              AcademicDropdown(
                key: const Key('section-field-academicYearId'),
                label: Strings.fieldAcademicYear,
                value: form.value(SectionFields.academicYearId),
                options: yearOptions(),
                errorText: form.errorFor(SectionFields.academicYearId),
                enabled: creating && !form.saving,
                onChanged: (String v) =>
                    vm.change(SectionFields.academicYearId, v),
              ),
              AcademicDropdown(
                key: const Key('section-field-gradeLevelId'),
                label: Strings.fieldGrade,
                value: form.value(SectionFields.gradeLevelId),
                options: gradeOptions(),
                errorText: form.errorFor(SectionFields.gradeLevelId),
                enabled: creating && !form.saving,
                onChanged: (String v) =>
                    vm.change(SectionFields.gradeLevelId, v),
              ),
              AcademicDropdown(
                key: const Key('section-field-campusId'),
                label: Strings.fieldCampus,
                value: form.value(SectionFields.campusId),
                options: campusOptions(),
                errorText: form.errorFor(SectionFields.campusId),
                enabled: !form.saving,
                onChanged: (String v) => vm.change(SectionFields.campusId, v),
              ),
              AcademicTextField(
                key: const Key('section-field-name'),
                label: Strings.fieldSectionName,
                initial: form.value(SectionFields.name),
                errorText: form.errorFor(SectionFields.name),
                enabled: !form.saving,
                onChanged: (String v) => vm.change(SectionFields.name, v),
              ),
              AcademicTextField(
                key: const Key('section-field-capacity'),
                label: Strings.fieldCapacity,
                initial: form.value(SectionFields.capacity),
                errorText: form.errorFor(SectionFields.capacity),
                enabled: !form.saving,
                number: true,
                onChanged: (String v) => vm.change(SectionFields.capacity, v),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class SubjectDialog extends ConsumerWidget {
  const SubjectDialog({super.key, this.subject});

  final Subject? subject;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = subjectEditViewModelProvider(subject);
    final AcademicEditState<Subject> state = ref.watch(provider);
    final SubjectEditViewModel vm = ref.read(provider.notifier);
    ref.listen<bool>(
      provider.select((AcademicEditState<Subject> s) => s.form.done),
      (bool? _, bool done) => closeWhenDone(context, done),
    );
    final EditFormState form = state.form;
    return FormDialogFrame(
      title: state.creating ? Strings.addSubject : Strings.editSubject,
      canSave: state.canSave,
      saving: form.saving,
      onSave: vm.save,
      message: form.formMessage,
      onReload: form.offerReload && !state.creating ? vm.reload : null,
      saveKey: const Key('subject-save'),
      body: Column(
        key: ValueKey<int?>(state.original?.version),
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          AdaptiveFieldGrid(
            children: <Widget>[
              AcademicTextField(
                key: const Key('subject-field-code'),
                label: Strings.fieldSubjectCode,
                initial: form.value(SubjectFields.code),
                errorText: form.errorFor(SubjectFields.code),
                enabled: !form.saving,
                readOnly: !state.creating,
                upperCase: true,
                onChanged: (String v) => vm.change(SubjectFields.code, v),
              ),
              AcademicTextField(
                key: const Key('subject-field-name'),
                label: Strings.fieldSubjectName,
                initial: form.value(SubjectFields.name),
                errorText: form.errorFor(SubjectFields.name),
                enabled: !form.saving,
                onChanged: (String v) => vm.change(SubjectFields.name, v),
              ),
            ],
          ),
          const SizedBox(height: 16),
          AcademicTextField(
            key: const Key('subject-field-description'),
            label: Strings.fieldDescription,
            initial: form.value(SubjectFields.description),
            errorText: form.errorFor(SubjectFields.description),
            enabled: !form.saving,
            maxLines: 3,
            onChanged: (String v) => vm.change(SubjectFields.description, v),
          ),
        ],
      ),
    );
  }
}
