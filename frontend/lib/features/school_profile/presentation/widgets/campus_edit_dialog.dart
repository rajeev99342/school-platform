import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:school_api_client/school_api_client.dart';

import '../../../../core/l10n/strings.dart';
import '../../../../shared/forms/edit_form_state.dart';
import '../../../../shared/forms/form_dialog.dart';
import '../../../../shared/school_config/campus_form.dart';
import '../../../../shared/school_config/widgets/address_fields_section.dart';
import '../view_models/campus_edit_view_model.dart';

/// Opens the add-campus form ([campus] null) or the edit form (name and
/// address; the code is read-only).
Future<void> showCampusEditDialog(BuildContext context, {Campus? campus}) =>
    showFormDialog<void>(context, CampusEditDialog(campus: campus));

class CampusEditDialog extends ConsumerWidget {
  const CampusEditDialog({super.key, this.campus});

  final Campus? campus;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = campusEditViewModelProvider(campus);
    final CampusEditState state = ref.watch(provider);
    final CampusEditViewModel vm = ref.read(provider.notifier);
    ref.listen<bool>(provider.select((CampusEditState s) => s.form.done), (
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
      title: state.creating ? Strings.addCampus : Strings.editCampus,
      canSave: state.canSave,
      saving: state.form.saving,
      onSave: vm.save,
      message: state.form.formMessage,
      onReload: state.form.offerReload && !state.creating ? vm.reload : null,
      saveKey: const Key('campus-save'),
      body: _CampusFields(
        key: ValueKey<int?>(state.original?.version),
        state: state,
        onChanged: vm.change,
        onDefaultChanged: vm.setDefault,
      ),
    );
  }
}

class _CampusFields extends StatefulWidget {
  const _CampusFields({
    super.key,
    required this.state,
    required this.onChanged,
    required this.onDefaultChanged,
  });

  final CampusEditState state;
  final void Function(String field, String value) onChanged;
  final void Function(bool value) onDefaultChanged;

  @override
  State<_CampusFields> createState() => _CampusFieldsState();
}

class _CampusFieldsState extends State<_CampusFields> {
  late final Map<String, TextEditingController> _controllers =
      <String, TextEditingController>{
        for (final String field in <String>[
          CampusFields.code,
          CampusFields.name,
        ])
          field: TextEditingController(text: widget.state.form.value(field)),
      };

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
    bool readOnly = false,
    bool upperCase = false,
  }) => TextField(
    key: Key('campus-field-$field'),
    controller: _controllers[field],
    enabled: !_form.saving && !readOnly,
    readOnly: readOnly,
    textCapitalization: upperCase
        ? TextCapitalization.characters
        : TextCapitalization.none,
    inputFormatters: upperCase
        ? const <UpperCaseTextFormatter>[UpperCaseTextFormatter()]
        : null,
    decoration: InputDecoration(
      labelText: label,
      errorText: _form.errorFor(field),
      errorMaxLines: 3,
      border: const OutlineInputBorder(),
    ),
    onChanged: (String v) => widget.onChanged(field, v),
  );

  @override
  Widget build(BuildContext context) {
    final CampusEditState state = widget.state;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        AdaptiveFieldGrid(
          children: <Widget>[
            _text(
              CampusFields.code,
              Strings.fieldCampusCode,
              readOnly: !state.codeEditable,
              upperCase: true,
            ),
            _text(CampusFields.name, Strings.fieldCampusName),
          ],
        ),
        const SizedBox(height: 24),
        AddressFieldsSection(form: _form, onChanged: widget.onChanged),
        if (state.creating) ...<Widget>[
          const SizedBox(height: 12),
          CheckboxListTile(
            key: const Key('campus-make-default'),
            contentPadding: EdgeInsets.zero,
            value: state.isDefault,
            title: const Text(Strings.makeDefaultOnCreate),
            onChanged: _form.saving
                ? null
                : (bool? v) => widget.onDefaultChanged(v ?? false),
          ),
        ],
      ],
    );
  }
}
