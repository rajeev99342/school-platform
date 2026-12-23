import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:school_api_client/school_api_client.dart';

import '../../../../core/l10n/strings.dart';
import '../../../../shared/forms/form_dialog.dart';
import '../../../../shared/school_config/widgets/profile_fields_section.dart';
import '../view_models/profile_edit_view_model.dart';

/// Opens the edit-profile form for [profile].
Future<void> showProfileEditDialog(
  BuildContext context,
  SchoolProfile profile,
) => showFormDialog<void>(context, ProfileEditDialog(profile: profile));

/// The edit-profile form (ADR-027 editable fields). Save stays disabled
/// until something changes; only changed fields are sent.
class ProfileEditDialog extends ConsumerWidget {
  const ProfileEditDialog({super.key, required this.profile});

  final SchoolProfile profile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = profileEditViewModelProvider(profile);
    final ProfileEditState state = ref.watch(provider);
    final ProfileEditViewModel vm = ref.read(provider.notifier);
    ref.listen<bool>(provider.select((ProfileEditState s) => s.form.done), (
      bool? _,
      bool done,
    ) {
      if (done) {
        final ScaffoldMessengerState? messenger = ScaffoldMessenger.maybeOf(
          context,
        );
        Navigator.of(context).pop();
        messenger?.showSnackBar(const SnackBar(content: Text(Strings.saved)));
      }
    });
    return FormDialogFrame(
      title: Strings.editSchoolProfile,
      canSave: state.canSave,
      saving: state.form.saving,
      onSave: vm.save,
      message: state.form.formMessage,
      onReload: state.form.offerReload ? vm.reload : null,
      saveKey: const Key('profile-save'),
      // Recreated (fresh controllers) when a reload brings a new version.
      body: ProfileFieldsSection(
        key: ValueKey<int>(state.original.version),
        form: state.form,
        onChanged: vm.change,
        schoolCode: state.original.code,
        managementTypeUnset: state.original.managementType == null,
      ),
    );
  }
}
