import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_api_client/school_api_client.dart';

import '../../../../core/errors/api_failure.dart';
import '../../../../core/l10n/strings.dart';
import '../../../../shared/forms/current_year.dart';
import '../../../../shared/forms/edit_form_state.dart';
import '../../data/platform_school_repository.dart';
import '../../domain/platform_school_form.dart';
import 'platform_school_list_view_model.dart';

@immutable
class PlatformSchoolEditState {
  const PlatformSchoolEditState({required this.original, required this.form});

  factory PlatformSchoolEditState.of(PlatformSchool? school) =>
      PlatformSchoolEditState(
        original: school,
        form: EditFormState(
          values: school == null
              ? newSchoolFormValues()
              : platformSchoolFormValues(school),
        ),
      );

  /// The school being edited (its versions are sent), or null when adding.
  final PlatformSchool? original;
  final EditFormState form;

  bool get creating => original == null;

  /// The default campus name and address can be edited (the school has a
  /// default campus).
  bool get hasDefaultCampus => original?.defaultCampus != null;

  bool get dirty {
    final PlatformSchool? school = original;
    if (school == null) {
      return !mapEquals(form.values, newSchoolFormValues());
    }
    return platformProfilePatch(school, form.values) != null ||
        platformCampusPatch(school, form.values) != null;
  }

  bool get canSave => dirty && !form.saving;

  PlatformSchoolEditState copyWith({
    PlatformSchool? original,
    EditFormState? form,
  }) => PlatformSchoolEditState(
    original: original ?? this.original,
    form: form ?? this.form,
  );
}

/// The Add school and Edit school form of the Platform Admin (ADR-028).
/// Editing sends the profile changes (school version) and the default
/// campus changes (campus version) as two merge patches, only for the part
/// that changed.
class PlatformSchoolEditViewModel extends Notifier<PlatformSchoolEditState> {
  PlatformSchoolEditViewModel(this._initial);

  final PlatformSchool? _initial;

  /// Set when a write of the current save succeeded, so the list must be
  /// reloaded even if a later write of the same save fails.
  bool _listStale = false;

  @override
  PlatformSchoolEditState build() => PlatformSchoolEditState.of(_initial);

  Map<String, String> _validate(Map<String, String> values) {
    final int year = ref.read(currentYearProvider);
    final PlatformSchool? school = state.original;
    return school == null
        ? validateNewSchool(values, currentYear: year)
        : validateSchoolEdit(school, values, currentYear: year);
  }

  void change(String field, String value) {
    state = state.copyWith(form: state.form.changed(field, value, _validate));
  }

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
    final PlatformSchool? school = state.original;
    _listStale = false;
    final bool saved = school == null ? await _create() : await _update(school);
    if (!ref.mounted) {
      return;
    }
    // The list also reloads after a partial save (profile saved, campus
    // failed), so a cancelled dialog never leaves a stale name or version
    // behind for a following status change.
    if (saved || _listStale) {
      await ref.read(platformSchoolListControllerProvider.notifier).reload();
    }
    if (saved && ref.mounted) {
      state = state.copyWith(
        form: state.form.copyWith(saving: false, done: true),
      );
    }
  }

  Future<bool> _create() async {
    state = state.copyWith(form: state.form.copyWith(saving: true));
    try {
      await ref
          .read(platformSchoolRepositoryProvider)
          .createSchool(platformSchoolCreate(state.form.values));
      return true;
    } on ApiFailure catch (failure) {
      if (ref.mounted) {
        state = state.copyWith(
          form: failure.kind == ApiFailureKind.duplicateCode
              // The generated temporary code collided: nothing to correct.
              ? state.form.failed(
                  failure,
                  fields: const <String, String>{},
                  message: Strings.errSchoolCodeTaken,
                )
              : state.form.failed(failure),
        );
      }
      return false;
    }
  }

  Future<bool> _update(PlatformSchool school) async {
    final PlatformSchoolPatch? profile = platformProfilePatch(
      school,
      state.form.values,
    );
    final PlatformCampusPatch? campus = platformCampusPatch(
      school,
      state.form.values,
    );
    if (profile == null && campus == null) {
      return false;
    }
    state = state.copyWith(form: state.form.copyWith(saving: true));
    final PlatformSchoolRepository repository = ref.read(
      platformSchoolRepositoryProvider,
    );
    final int id = school.profile.id;
    if (profile != null) {
      try {
        final PlatformSchool updated = await repository.updateSchool(
          id,
          profile,
        );
        _listStale = true;
        // Kept as the new original, so a failed campus save never resends
        // the profile with a stale version.
        if (ref.mounted) {
          state = state.copyWith(original: updated);
        }
      } on ApiFailure catch (failure) {
        if (ref.mounted) {
          state = state.copyWith(form: state.form.failed(failure));
        }
        return false;
      }
    }
    if (campus != null && ref.mounted) {
      try {
        final PlatformSchool updated = await repository.updateDefaultCampus(
          id,
          campus,
        );
        if (ref.mounted) {
          state = state.copyWith(original: updated);
        }
      } on ApiFailure catch (failure) {
        if (ref.mounted) {
          state = state.copyWith(
            form: state.form.failed(
              failure,
              fields: campusFieldErrorsForSchoolForm(failure.fieldErrors),
            ),
          );
        }
        return false;
      }
    }
    return ref.mounted;
  }

  /// After a conflict: re-reads the school and restarts the form from it
  /// (local edits are dropped, so nothing stale is sent). The list is
  /// reloaded too, so both show the same versions.
  Future<void> reload() async {
    final PlatformSchool? school = state.original;
    if (school == null) {
      return;
    }
    state = state.copyWith(form: state.form.copyWith(saving: true));
    final PlatformSchool latest;
    try {
      latest = await ref
          .read(platformSchoolRepositoryProvider)
          .getSchool(school.profile.id);
    } on ApiFailure catch (failure) {
      if (ref.mounted) {
        state = state.copyWith(form: state.form.failed(failure));
      }
      return;
    }
    if (!ref.mounted) {
      return;
    }
    state = PlatformSchoolEditState.of(latest);
    await ref.read(platformSchoolListControllerProvider.notifier).reload();
  }
}

final platformSchoolEditViewModelProvider = NotifierProvider.autoDispose
    .family<
      PlatformSchoolEditViewModel,
      PlatformSchoolEditState,
      PlatformSchool?
    >(PlatformSchoolEditViewModel.new);
