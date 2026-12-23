import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_api_client/school_api_client.dart';

import '../../../../core/errors/api_failure.dart';
import '../../../../core/l10n/strings.dart';
import '../../../../shared/forms/edit_form_state.dart';
import '../../../../shared/school_config/field_rules.dart';
import '../../data/school_profile_repository.dart';
import 'school_profile_view_model.dart';

/// The single field of the set-school-code form (the request-body path).
const String schoolCodeField = 'code';

/// The two steps of the dialog: typing the code, then confirming that it is
/// permanent.
enum SchoolCodeStep { entry, confirm }

@immutable
class SchoolCodeState {
  const SchoolCodeState({
    required this.original,
    required this.form,
    this.step = SchoolCodeStep.entry,
    this.alreadySet = false,
  });

  factory SchoolCodeState.of(SchoolProfile profile) => SchoolCodeState(
    original: profile,
    form: const EditFormState(values: <String, String>{schoolCodeField: ''}),
    alreadySet: profile.codeFinalizedAt != null,
  );

  /// The profile last read: its `version` is sent.
  final SchoolProfile original;
  final EditFormState form;
  final SchoolCodeStep step;

  /// The code turned out to be set already (by someone else, or by an
  /// earlier request whose answer was lost): nothing more can be sent.
  final bool alreadySet;

  String get code => form.value(schoolCodeField);

  String? get codeError => form.errorFor(schoolCodeField);

  /// The form-level message. A failure shown under the field (a taken or
  /// invalid code) is not repeated here.
  String? get message {
    if (alreadySet) {
      return Strings.errSchoolCodeAlreadySet;
    }
    final ApiFailure? failure = form.failure;
    if (failure == null) {
      return null;
    }
    if (form.serverErrors.containsKey(schoolCodeField)) {
      return null;
    }
    return form.formMessage;
  }

  /// Reload is offered only when the view model could not re-read the
  /// profile itself (a version conflict it already handled has a message).
  bool get offerReload =>
      !alreadySet && form.offerReload && form.failureMessage == null;

  /// Continue (entry step) is enabled.
  bool get canReview => !alreadySet && !form.saving && code.isNotEmpty;

  /// Set code permanently (confirm step) is enabled.
  bool get canConfirm => !alreadySet && !form.saving;

  SchoolCodeState copyWith({
    SchoolProfile? original,
    EditFormState? form,
    SchoolCodeStep? step,
    bool? alreadySet,
  }) => SchoolCodeState(
    original: original ?? this.original,
    form: form ?? this.form,
    step: step ?? this.step,
    alreadySet: alreadySet ?? this.alreadySet,
  );
}

/// The Principal's set-school-code dialog (ADR-029). The client rules give
/// early feedback; the server decides. The code is confirmed as permanent
/// before it is sent, and is sent exactly as typed (the input formatter
/// upper-cases it).
class SchoolCodeViewModel extends Notifier<SchoolCodeState> {
  SchoolCodeViewModel(this._initial);

  final SchoolProfile _initial;

  @override
  SchoolCodeState build() => SchoolCodeState.of(_initial);

  static Map<String, String> _validate(Map<String, String> values) {
    final String? error = FieldRules.schoolCode(values[schoolCodeField] ?? '');
    return error == null
        ? const <String, String>{}
        : <String, String>{schoolCodeField: error};
  }

  void change(String value) {
    state = state.copyWith(
      form: state.form
          .changed(schoolCodeField, value, _validate)
          .copyWith(failure: () => null),
    );
  }

  /// Checks the client rules, then shows the permanence confirmation.
  void review() {
    if (!state.canReview) {
      return;
    }
    final Map<String, String> errors = _validate(state.form.values);
    state = state.copyWith(
      form: state.form.copyWith(
        submitted: true,
        clientErrors: errors,
        failure: () => null,
      ),
      step: errors.isEmpty ? SchoolCodeStep.confirm : SchoolCodeStep.entry,
    );
  }

  /// Back from the confirmation to the code field.
  void back() {
    if (state.form.saving) {
      return;
    }
    state = state.copyWith(step: SchoolCodeStep.entry);
  }

  /// Sends the confirmed code. Never resent automatically: the code is
  /// permanent, so after a stale version the user confirms again.
  Future<void> confirm() async {
    if (!state.canConfirm || state.step != SchoolCodeStep.confirm) {
      return;
    }
    if (_validate(state.form.values).isNotEmpty) {
      state = state.copyWith(step: SchoolCodeStep.entry);
      return;
    }
    state = state.copyWith(
      form: state.form.copyWith(saving: true, failure: () => null),
    );
    final SchoolProfile updated;
    try {
      updated = await ref
          .read(schoolProfileRepositoryProvider)
          .finalizeCode(code: state.code, version: state.original.version);
    } on ApiFailure catch (failure) {
      if (ref.mounted) {
        await _failed(failure);
      }
      return;
    }
    if (!ref.mounted) {
      return;
    }
    ref.read(schoolProfileControllerProvider.notifier).replace(updated);
    state = state.copyWith(
      original: updated,
      form: state.form.copyWith(saving: false, done: true),
    );
  }

  Future<void> _failed(ApiFailure failure) async {
    switch (failure.kind) {
      case ApiFailureKind.duplicateCode:
        state = state.copyWith(
          step: SchoolCodeStep.entry,
          form: state.form.failed(
            failure,
            fields: const <String, String>{
              schoolCodeField: Strings.errSchoolCodeUsed,
            },
          ),
        );
      case ApiFailureKind.validation:
        state = state.copyWith(
          step: SchoolCodeStep.entry,
          form: state.form.failed(failure),
        );
      case ApiFailureKind.stateConflict:
      case ApiFailureKind.versionConflict:
        await _reloadAfter(failure);
      case ApiFailureKind.duplicateName:
      case ApiFailureKind.duplicateDisplayOrder:
      case ApiFailureKind.academicYearOverlap:
      case ApiFailureKind.invalidRequest:
      case ApiFailureKind.permissionDenied:
      case ApiFailureKind.schoolAccessDenied:
      case ApiFailureKind.notFound:
      case ApiFailureKind.network:
      case ApiFailureKind.unknown:
        state = state.copyWith(form: state.form.failed(failure));
    }
  }

  /// After a conflict: re-reads the profile. Already finalized -> the
  /// already-set message. Otherwise (a stale version) back to the
  /// confirmation with the same code and the new version: the user must
  /// confirm again.
  Future<void> _reloadAfter(ApiFailure failure) async {
    final bool stateConflict = failure.kind == ApiFailureKind.stateConflict;
    final SchoolProfile latest;
    try {
      latest = await ref.read(schoolProfileRepositoryProvider).getProfile();
    } on ApiFailure {
      if (!ref.mounted) {
        return;
      }
      if (stateConflict) {
        // The server said so; the screen re-reads the profile itself.
        ref.invalidate(schoolProfileControllerProvider);
        state = state.copyWith(
          alreadySet: true,
          form: state.form.copyWith(saving: false),
        );
      } else {
        state = state.copyWith(form: state.form.failed(failure));
      }
      return;
    }
    if (!ref.mounted) {
      return;
    }
    ref.read(schoolProfileControllerProvider.notifier).replace(latest);
    if (stateConflict || latest.codeFinalizedAt != null) {
      state = state.copyWith(
        original: latest,
        alreadySet: true,
        form: state.form.copyWith(saving: false),
      );
      return;
    }
    state = state.copyWith(
      original: latest,
      step: SchoolCodeStep.confirm,
      form: state.form.failed(
        failure,
        message: Strings.errSchoolCodeDetailsChanged,
      ),
    );
  }

  /// Re-reads the profile after a failure (keeps the typed code).
  Future<void> reload() async {
    state = state.copyWith(
      form: state.form.copyWith(saving: true, failure: () => null),
    );
    final SchoolProfile latest;
    try {
      latest = await ref.read(schoolProfileRepositoryProvider).getProfile();
    } on ApiFailure catch (failure) {
      if (ref.mounted) {
        state = state.copyWith(form: state.form.failed(failure));
      }
      return;
    }
    if (!ref.mounted) {
      return;
    }
    ref.read(schoolProfileControllerProvider.notifier).replace(latest);
    state = state.copyWith(
      original: latest,
      alreadySet: latest.codeFinalizedAt != null,
      form: state.form.copyWith(saving: false),
    );
  }
}

final schoolCodeViewModelProvider = NotifierProvider.autoDispose
    .family<SchoolCodeViewModel, SchoolCodeState, SchoolProfile>(
      SchoolCodeViewModel.new,
    );
