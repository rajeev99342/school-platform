import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/strings.dart';
import '../../forms/edit_form_state.dart';
import '../../forms/form_dialog.dart';
import '../campus_form.dart';
import '../reference_data.dart';

/// The "Address" heading and the postal address fields of a campus form
/// (keys `address.line1` and so on, as in the request body). Used by the
/// campus form and the Platform Admin's school form.
///
/// Holds its text controllers: give it a key that changes when the form
/// restarts from new values.
class AddressFieldsSection extends StatefulWidget {
  const AddressFieldsSection({
    super.key,
    required this.form,
    required this.onChanged,
    this.keyPrefix = 'campus-field',
  });

  final EditFormState form;
  final void Function(String field, String value) onChanged;

  /// Field keys are `$keyPrefix-$field`.
  final String keyPrefix;

  @override
  State<AddressFieldsSection> createState() => _AddressFieldsSectionState();
}

class _AddressFieldsSectionState extends State<AddressFieldsSection> {
  late final Map<String, TextEditingController> _controllers =
      <String, TextEditingController>{
        for (final String field in CampusFields.address)
          if (field != CampusFields.state)
            field: TextEditingController(text: widget.form.value(field)),
      };

  @override
  void dispose() {
    for (final TextEditingController c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  EditFormState get _form => widget.form;

  Widget _text(String field, String label, {TextInputType? keyboard}) =>
      TextField(
        key: Key('${widget.keyPrefix}-$field'),
        controller: _controllers[field],
        enabled: !_form.saving,
        keyboardType: keyboard,
        decoration: InputDecoration(
          labelText: label,
          errorText: _form.errorFor(field),
          errorMaxLines: 3,
          border: const OutlineInputBorder(),
        ),
        onChanged: (String v) => widget.onChanged(field, v),
      );

  Widget _stateDropdown() {
    final String current = _form.value(CampusFields.state);
    final List<String> codes = <String>[
      '',
      ...indianStates.keys,
      if (current.isNotEmpty && !indianStates.containsKey(current)) current,
    ];
    return DropdownButtonFormField<String>(
      key: Key('${widget.keyPrefix}-${CampusFields.state}'),
      initialValue: current,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: Strings.fieldState,
        errorText: _form.errorFor(CampusFields.state),
        border: const OutlineInputBorder(),
      ),
      items: <DropdownMenuItem<String>>[
        for (final String code in codes)
          DropdownMenuItem<String>(
            value: code,
            child: Text(
              code.isEmpty ? Strings.notSet : indianStates[code] ?? code,
              overflow: TextOverflow.ellipsis,
            ),
          ),
      ],
      onChanged: _form.saving
          ? null
          : (String? v) => widget.onChanged(CampusFields.state, v ?? ''),
    );
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      Text(Strings.address, style: Theme.of(context).textTheme.titleSmall),
      const SizedBox(height: 12),
      AdaptiveFieldGrid(
        children: <Widget>[
          _text(CampusFields.line1, Strings.fieldLine1),
          _text(CampusFields.line2, Strings.fieldLine2),
          _text(CampusFields.city, Strings.fieldCity),
          _text(CampusFields.district, Strings.fieldDistrict),
          _stateDropdown(),
          _text(
            CampusFields.pinCode,
            Strings.fieldPinCode,
            keyboard: TextInputType.number,
          ),
          _text(
            CampusFields.mapUrl,
            Strings.fieldMapUrl,
            keyboard: TextInputType.url,
          ),
        ],
      ),
    ],
  );
}
