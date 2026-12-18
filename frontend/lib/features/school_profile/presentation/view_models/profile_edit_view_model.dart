import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_api_client/school_api_client.dart';

import '../../../../core/errors/api_failure.dart';
import '../../../../core/tenancy/current_user_repository.dart';
import '../../data/school_profile_repository.dart';
import '../../../../shared/forms/current_year.dart';
import '../../../../shared/forms/edit_form_state.dart';
import '../../../../shared/school_config/profile_form.dart';
import 'school_profile_view_model.dart';

@immutable
class ProfileEditState {
  const ProfileEditState({required this.original, required this.form});

  factory ProfileEditState.of(SchoolProfile profile) => ProfileEditState(
    original: profile,
    form: EditFormState(values: profileFormValues(profile)),
  );

  /// The profile the edits apply to (its `version` is sent).
  final SchoolProfile original;
  final EditFormState form;

  /// Something differs from [original].
  bool get dirty => profilePatch(original, form.values) != null;

  bool get canSave => dirty && !form.saving;

  ProfileEditState withForm(EditFormState form) =>
      ProfileEditState(original: original, form: form);
}

/// The edit-profile form. Sends only the changed fields with the version
/// last read; after a rename `/me` is refreshed so the school switcher and
/// app bar show the new name.
class ProfileEditViewModel extends Notifier<ProfileEditState> {
  ProfileEditViewModel(this._initial);

  final SchoolProfile _initial;

  @override
  ProfileEditState build() => ProfileEditState.of(_initial);

  Map<String, String> _validate(Map<String, String> values) => validateProfile(
    state.original,
    values,
    currentYear: ref.read(currentYearProvider),
  );

  void change(String field, String value) {
    state = state.withForm(state.form.changed(field, value, _validate));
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
    final SchoolProfilePatch? patch = profilePatch(
      state.original,
      state.form.values,
    );
    if (patch == null) {
      return;
    }
    state = state.withForm(state.form.copyWith(saving: true));
    final SchoolProfile updated;
    try {
      updated = await ref
          .read(schoolProfileRepositoryProvider)
          .updateProfile(patch);
    } on ApiFailure catch (failure) {
      if (ref.mounted) {
        state = state.withForm(state.form.failed(failure));
      }
      return;
    }
    if (!ref.mounted) {
      return;
    }
    ref.read(schoolProfileControllerProvider.notifier).replace(updated);
    if (patch.name != null) {
      // The school name shown by the shell comes from `/me`.
      ref.invalidate(currentUserProvider);
    }
    state = ProfileEditState(
      original: updated,
      form: EditFormState(values: profileFormValues(updated), done: true),
    );
  }

  /// After a conflict: re-reads the profile and restarts the form from it
  /// (local edits are dropped, so nothing stale is sent).
  Future<void> reload() async {
    state = state.withForm(state.form.copyWith(saving: true));
    final SchoolProfile latest;
    try {
      latest = await ref.read(schoolProfileRepositoryProvider).getProfile();
    } on ApiFailure catch (failure) {
      if (ref.mounted) {
        state = state.withForm(state.form.failed(failure));
      }
      return;
    }
    if (!ref.mounted) {
      return;
    }
    ref.read(schoolProfileControllerProvider.notifier).replace(latest);
    state = ProfileEditState.of(latest);
  }
}

final profileEditViewModelProvider = NotifierProvider.autoDispose
    .family<ProfileEditViewModel, ProfileEditState, SchoolProfile>(
      ProfileEditViewModel.new,
    );
