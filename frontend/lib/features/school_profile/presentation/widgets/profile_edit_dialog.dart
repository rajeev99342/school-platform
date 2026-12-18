import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:school_api_client/school_api_client.dart';

import '../../../../core/l10n/strings.dart';
import '../../domain/profile_form.dart';
import '../../domain/reference_data.dart';
import '../view_models/edit_form_state.dart';
import '../view_models/profile_edit_view_model.dart';
import 'form_dialog.dart';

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
      body: _ProfileFields(
        key: ValueKey<int>(state.original.version),
        state: state,
        onChanged: vm.change,
      ),
    );
  }
}

class _ProfileFields extends StatefulWidget {
  const _ProfileFields({
    super.key,
    required this.state,
    required this.onChanged,
  });

  final ProfileEditState state;
  final void Function(String field, String value) onChanged;

  @override
  State<_ProfileFields> createState() => _ProfileFieldsState();
}

class _ProfileFieldsState extends State<_ProfileFields> {
  late final Map<String, TextEditingController> _controllers =
      <String, TextEditingController>{
        for (final String field in _textFields)
          field: TextEditingController(text: widget.state.form.value(field)),
      };

  static const List<String> _textFields = <String>[
    ProfileFields.name,
    ProfileFields.shortName,
    ProfileFields.affiliationNumber,
    ProfileFields.udiseCode,
    ProfileFields.establishedYear,
    ProfileFields.mediumOfInstruction,
    ProfileFields.contactPhone,
    ProfileFields.contactEmail,
    ProfileFields.website,
  ];

  @override
  void dispose() {
    for (final TextEditingController c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  EditFormState get _form => widget.state.form;

  Widget _text(
    String field,
    String label, {
    TextInputType? keyboard,
    String? hint,
  }) => TextField(
    key: Key('profile-field-$field'),
    controller: _controllers[field],
    enabled: !_form.saving,
    keyboardType: keyboard,
    decoration: InputDecoration(
      labelText: label,
      hintText: hint,
      errorText: _form.errorFor(field),
      errorMaxLines: 3,
      border: const OutlineInputBorder(),
    ),
    onChanged: (String v) => widget.onChanged(field, v),
  );

  Widget _dropdown(
    String field,
    String label,
    List<String> options,
    String Function(String) labelOf,
  ) {
    final String current = _form.value(field);
    final List<String> items = <String>[
      ...options,
      if (!options.contains(current)) current,
    ];
    return DropdownButtonFormField<String>(
      key: Key('profile-field-$field'),
      initialValue: current,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: label,
        errorText: _form.errorFor(field),
        errorMaxLines: 3,
        border: const OutlineInputBorder(),
      ),
      items: <DropdownMenuItem<String>>[
        for (final String item in items)
          DropdownMenuItem<String>(
            value: item,
            child: Text(
              item.isEmpty ? Strings.notSet : labelOf(item),
              overflow: TextOverflow.ellipsis,
            ),
          ),
      ],
      onChanged: _form.saving
          ? null
          : (String? v) => widget.onChanged(field, v ?? ''),
    );
  }

  @override
  Widget build(BuildContext context) {
    final SchoolProfile original = widget.state.original;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text(
          '${Strings.fieldSchoolCode}: ${original.code}',
          key: const Key('profile-code-readonly'),
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 16),
        AdaptiveFieldGrid(
          children: <Widget>[
            _text(ProfileFields.name, Strings.fieldName),
            _text(ProfileFields.shortName, Strings.fieldShortName),
            _dropdown(ProfileFields.board, Strings.fieldBoard, <String>[
              for (final SchoolBoard b in SchoolBoard.values) b.name,
            ], Strings.boardLabel),
            _dropdown(
              ProfileFields.managementType,
              Strings.fieldManagementType,
              <String>[
                // "Not set" only while unset: it cannot be cleared.
                if (original.managementType == null) '',
                for (final SchoolManagementType t
                    in SchoolManagementType.values)
                  t.name,
              ],
              Strings.managementTypeLabel,
            ),
            _text(
              ProfileFields.affiliationNumber,
              Strings.fieldAffiliationNumber,
            ),
            _text(
              ProfileFields.udiseCode,
              Strings.fieldUdiseCode,
              keyboard: TextInputType.number,
            ),
            _text(
              ProfileFields.establishedYear,
              Strings.fieldEstablishedYear,
              keyboard: TextInputType.number,
            ),
            _text(ProfileFields.mediumOfInstruction, Strings.fieldMedium),
            _text(
              ProfileFields.contactPhone,
              Strings.fieldContactPhone,
              keyboard: TextInputType.phone,
              hint: Strings.phoneHint,
            ),
            _text(
              ProfileFields.contactEmail,
              Strings.fieldContactEmail,
              keyboard: TextInputType.emailAddress,
            ),
            _text(
              ProfileFields.website,
              Strings.fieldWebsite,
              keyboard: TextInputType.url,
            ),
            _dropdown(
              ProfileFields.timezone,
              Strings.fieldTimezone,
              commonTimezones,
              (String id) => id,
            ),
          ],
        ),
      ],
    );
  }
}
