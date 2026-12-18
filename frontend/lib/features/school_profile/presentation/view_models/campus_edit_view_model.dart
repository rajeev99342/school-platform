import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_api_client/school_api_client.dart';

import '../../../../core/errors/api_failure.dart';
import '../../../../core/l10n/strings.dart';
import '../../data/school_profile_repository.dart';
import '../../../../shared/forms/edit_form_state.dart';
import '../../../../shared/school_config/campus_form.dart';
import '../../domain/campus_actions.dart';
import 'school_profile_view_model.dart';

@immutable
class CampusEditState {
  const CampusEditState({
    required this.original,
    required this.form,
    this.isDefault = false,
  });

  factory CampusEditState.of(Campus? campus) => CampusEditState(
    original: campus,
    form: EditFormState(values: campusFormValues(campus)),
  );

  /// The campus being edited, or null when adding one.
  final Campus? original;
  final EditFormState form;

  /// "Make this the default campus" (adding only).
  final bool isDefault;

  bool get creating => original == null;

  /// The code is typed only when adding; it is immutable afterwards.
  bool get codeEditable => creating;

  bool get dirty {
    final Campus? campus = original;
    if (campus == null) {
      return form.values.values.any((String v) => v.isNotEmpty);
    }
    return campusEditPatch(campus, form.values) != null;
  }

  bool get canSave => dirty && !form.saving;

  CampusEditState copyWith({EditFormState? form, bool? isDefault}) =>
      CampusEditState(
        original: original,
        form: form ?? this.form,
        isDefault: isDefault ?? this.isDefault,
      );
}

/// Add-campus and edit-campus (name and address) form.
class CampusEditViewModel extends Notifier<CampusEditState> {
  CampusEditViewModel(this._initial);

  final Campus? _initial;

  @override
  CampusEditState build() => CampusEditState.of(_initial);

  Map<String, String> _validate(Map<String, String> values) =>
      validateCampus(values, creating: state.creating);

  void change(String field, String value) {
    state = state.copyWith(form: state.form.changed(field, value, _validate));
  }

  void setDefault(bool value) => state = state.copyWith(isDefault: value);

  Future<void> save() async {
    if (state.form.saving) {
      return;
    }
    final Map<String, String> errors = _validate(state.form.values);
    state = state.copyWith(
      form: state.form.copyWith(
        submitted: true,
        clientErrors: errors,
        failure: () => null,
      ),
    );
    if (errors.isNotEmpty) {
      return;
    }
    final SchoolProfileRepository repository = ref.read(
      schoolProfileRepositoryProvider,
    );
    final Campus? campus = state.original;
    final Future<Campus> request;
    CampusPatch? sent;
    if (campus == null) {
      request = repository.createCampus(
        campusCreate(state.form.values, isDefault: state.isDefault),
      );
    } else {
      final CampusPatch? patch = campusEditPatch(campus, state.form.values);
      if (patch == null) {
        return;
      }
      sent = patch;
      request = repository.updateCampus(campus.id, patch);
    }
    state = state.copyWith(form: state.form.copyWith(saving: true));
    try {
      await request;
    } on ApiFailure catch (failure) {
      if (ref.mounted) {
        state = state.copyWith(form: _failed(failure, campus, sent));
      }
      return;
    }
    if (!ref.mounted) {
      return;
    }
    await ref.read(campusListControllerProvider.notifier).reload();
    if (ref.mounted) {
      state = state.copyWith(
        form: state.form.copyWith(saving: false, done: true),
      );
    }
  }

  /// After a conflict: re-reads the list and restarts the form from the
  /// latest copy of the campus (local edits are dropped).
  Future<void> reload() async {
    final Campus? campus = state.original;
    if (campus == null) {
      return;
    }
    state = state.copyWith(form: state.form.copyWith(saving: true));
    // Reloads the screen's list too, so both show the same versions.
    await ref.read(campusListControllerProvider.notifier).reload();
    if (!ref.mounted) {
      return;
    }
    final AsyncValue<List<Campus>> list = ref.read(
      campusListControllerProvider,
    );
    if (list.hasError || !list.hasValue) {
      state = state.copyWith(
        form: state.form.failed(ApiFailure.from(list.error ?? 'no list')),
      );
      return;
    }
    final Campus? latest = list.requireValue
        .where((Campus c) => c.id == campus.id)
        .firstOrNull;
    state = latest == null
        ? state.copyWith(
            form: state.form.failed(const ApiFailure(ApiFailureKind.notFound)),
          )
        : CampusEditState.of(latest);
  }

  EditFormState _failed(ApiFailure failure, Campus? campus, CampusPatch? sent) {
    if (failure.kind == ApiFailureKind.duplicateCode) {
      return state.form.failed(
        failure,
        fields: const <String, String>{
          CampusFields.code: Strings.errDuplicateCode,
        },
      );
    }
    if (failure.kind == ApiFailureKind.stateConflict) {
      return state.form.failed(
        failure,
        message: campus == null || sent == null
            ? Strings.errCampusStateConflict
            : campusStateConflictMessage(
                campus: campus,
                patch: sent,
                campuses:
                    ref.read(campusListControllerProvider).value ??
                    <Campus>[campus],
              ),
      );
    }
    return state.form.failed(failure);
  }
}

final campusEditViewModelProvider = NotifierProvider.autoDispose
    .family<CampusEditViewModel, CampusEditState, Campus?>(
      CampusEditViewModel.new,
    );
