import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:school_api_client/school_api_client.dart';

import '../../../../core/l10n/strings.dart';
import '../../../../shared/forms/form_dialog.dart';
import '../../../../shared/school_config/widgets/address_fields_section.dart';
import '../../../../shared/school_config/widgets/profile_fields_section.dart';
import '../../domain/platform_school_form.dart';
import '../view_models/platform_school_edit_view_model.dart';

/// Field keys of the school form are `platform-field-<field>`.
const String platformFieldKeyPrefix = 'platform-field';

/// Opens the Add school form ([school] null) or the Edit school form.
Future<void> showPlatformSchoolDialog(
  BuildContext context, {
  PlatformSchool? school,
}) => showFormDialog<void>(context, PlatformSchoolDialog(school: school));

/// The Platform Admin's school form: the profile fields and the default
/// campus address; when editing, also the default campus name (ADR-028).
class PlatformSchoolDialog extends ConsumerWidget {
  const PlatformSchoolDialog({super.key, this.school});

  final PlatformSchool? school;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = platformSchoolEditViewModelProvider(school);
    final PlatformSchoolEditState state = ref.watch(provider);
    final PlatformSchoolEditViewModel vm = ref.read(provider.notifier);
    ref.listen<bool>(
      provider.select((PlatformSchoolEditState s) => s.form.done),
      (bool? _, bool done) {
        if (done) {
          final ScaffoldMessengerState? messenger = ScaffoldMessenger.maybeOf(
            context,
          );
          Navigator.of(context).pop();
          messenger?.showSnackBar(
            SnackBar(
              content: Text(
                state.creating ? Strings.schoolAdded : Strings.saved,
              ),
            ),
          );
        }
      },
    );
    return FormDialogFrame(
      title: state.creating ? Strings.addSchool : Strings.editSchool,
      canSave: state.canSave,
      saving: state.form.saving,
      onSave: vm.save,
      message: state.form.formMessage,
      onReload: state.form.offerReload && !state.creating ? vm.reload : null,
      saveKey: const Key('platform-school-save'),
      body: _SchoolFields(
        // Recreated (fresh controllers) when a reload brings new versions.
        key: ValueKey<(int?, int?)>((
          state.original?.profile.version,
          state.original?.defaultCampus?.version,
        )),
        state: state,
        onChanged: vm.change,
      ),
    );
  }
}

class _SchoolFields extends StatefulWidget {
  const _SchoolFields({
    super.key,
    required this.state,
    required this.onChanged,
  });

  final PlatformSchoolEditState state;
  final void Function(String field, String value) onChanged;

  @override
  State<_SchoolFields> createState() => _SchoolFieldsState();
}

class _SchoolFieldsState extends State<_SchoolFields> {
  late final TextEditingController _campusName = TextEditingController(
    text: widget.state.form.value(PlatformSchoolFields.campusName),
  );

  @override
  void dispose() {
    _campusName.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final PlatformSchoolEditState state = widget.state;
    final PlatformSchool? original = state.original;
    final ThemeData theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        ProfileFieldsSection(
          form: state.form,
          onChanged: widget.onChanged,
          keyPrefix: platformFieldKeyPrefix,
          schoolCode: original?.profile.code,
          showCodeStatus: true,
          codeFinalizedAt: original?.profile.codeFinalizedAt,
          managementTypeUnset: original?.profile.managementType == null,
        ),
        const SizedBox(height: 24),
        Text(Strings.defaultCampus, style: theme.textTheme.titleMedium),
        const SizedBox(height: 12),
        if (state.creating) ...<Widget>[
          Text(
            Strings.newSchoolNote,
            key: const Key('platform-new-school-note'),
            style: theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: 12),
        ],
        if (!state.creating && !state.hasDefaultCampus)
          Text(
            Strings.noDefaultCampus,
            key: const Key('platform-no-default-campus'),
            style: theme.textTheme.bodyMedium,
          )
        else ...<Widget>[
          if (!state.creating) ...<Widget>[
            AdaptiveFieldGrid(
              children: <Widget>[
                TextField(
                  key: const Key(
                    '$platformFieldKeyPrefix-${PlatformSchoolFields.campusName}',
                  ),
                  controller: _campusName,
                  enabled: !state.form.saving,
                  decoration: InputDecoration(
                    labelText: Strings.fieldCampusName,
                    errorText: state.form.errorFor(
                      PlatformSchoolFields.campusName,
                    ),
                    errorMaxLines: 3,
                    border: const OutlineInputBorder(),
                  ),
                  onChanged: (String v) =>
                      widget.onChanged(PlatformSchoolFields.campusName, v),
                ),
              ],
            ),
            const SizedBox(height: 16),
          ],
          AddressFieldsSection(
            form: state.form,
            onChanged: widget.onChanged,
            keyPrefix: platformFieldKeyPrefix,
          ),
        ],
      ],
    );
  }
}
