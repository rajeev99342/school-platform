import 'package:material_ui/material_ui.dart';
import 'package:school_api_client/school_api_client.dart';

import '../../../core/l10n/strings.dart';
import '../../forms/edit_form_state.dart';
import '../../forms/form_dialog.dart';
import '../profile_form.dart';
import '../reference_data.dart';
import 'school_code_status_chip.dart';

/// The school profile fields (ADR-027) of a form: text fields, the board,
/// management type and time zone dropdowns. Used by the School Admin's
/// profile form and the Platform Admin's school form.
///
/// Holds its text controllers: give it a key that changes when the form
/// restarts from new values (for example the version after a reload).
class ProfileFieldsSection extends StatefulWidget {
  const ProfileFieldsSection({
    super.key,
    required this.form,
    required this.onChanged,
    this.keyPrefix = 'profile-field',
    this.schoolCode,
    this.managementTypeUnset = true,
    this.showCodeStatus = false,
    this.codeFinalizedAt,
  });

  final EditFormState form;
  final void Function(String field, String value) onChanged;

  /// Field keys are `$keyPrefix-$field`.
  final String keyPrefix;

  /// Shown read-only above the fields; hidden when null (a new school).
  final String? schoolCode;

  /// Offer "Not set" for the management type: only while it is unset (it
  /// cannot be cleared once set).
  final bool managementTypeUnset;

  /// Show the Temporary or Permanent chip next to [schoolCode] (ADR-029).
  final bool showCodeStatus;

  /// When the code was made permanent; null while it is temporary.
  final DateTime? codeFinalizedAt;

  @override
  State<ProfileFieldsSection> createState() => _ProfileFieldsSectionState();
}

class _ProfileFieldsSectionState extends State<ProfileFieldsSection> {
  late final Map<String, TextEditingController> _controllers =
      <String, TextEditingController>{
        for (final String field in _textFields)
          field: TextEditingController(text: widget.form.value(field)),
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

  EditFormState get _form => widget.form;

  Widget _text(
    String field,
    String label, {
    TextInputType? keyboard,
    String? hint,
  }) => TextField(
    key: Key('${widget.keyPrefix}-$field'),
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
      key: Key('${widget.keyPrefix}-$field'),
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
    final String? code = widget.schoolCode;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        if (code != null) ...<Widget>[
          Wrap(
            spacing: 8,
            runSpacing: 4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: <Widget>[
              Text(
                '${Strings.fieldSchoolCode}: $code',
                key: const Key('profile-code-readonly'),
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              if (widget.showCodeStatus)
                SchoolCodeStatusChip(
                  key: const Key('profile-code-status'),
                  finalizedAt: widget.codeFinalizedAt,
                ),
            ],
          ),
          const SizedBox(height: 16),
        ],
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
                if (widget.managementTypeUnset) '',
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
