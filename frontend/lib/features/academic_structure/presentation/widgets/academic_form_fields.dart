import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:school_api_client/school_api_client.dart';

import '../../../../core/l10n/strings.dart';
import '../../../../shared/forms/form_dialog.dart';
import '../../domain/academic_forms.dart';

/// A text field of an academic-structure form: its controller is created
/// once from [initial] (the dialog remounts it when the form restarts).
class AcademicTextField extends StatefulWidget {
  const AcademicTextField({
    super.key,
    required this.label,
    required this.initial,
    required this.onChanged,
    this.errorText,
    this.enabled = true,
    this.readOnly = false,
    this.upperCase = false,
    this.number = false,
    this.maxLines = 1,
  });

  final String label;
  final String initial;
  final ValueChanged<String> onChanged;
  final String? errorText;
  final bool enabled;
  final bool readOnly;
  final bool upperCase;
  final bool number;
  final int maxLines;

  @override
  State<AcademicTextField> createState() => _AcademicTextFieldState();
}

class _AcademicTextFieldState extends State<AcademicTextField> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.initial,
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => TextField(
    controller: _controller,
    enabled: widget.enabled && !widget.readOnly,
    readOnly: widget.readOnly,
    maxLines: widget.maxLines,
    keyboardType: widget.number ? TextInputType.number : null,
    textCapitalization: widget.upperCase
        ? TextCapitalization.characters
        : TextCapitalization.none,
    inputFormatters: <TextInputFormatter>[
      if (widget.upperCase) const UpperCaseTextFormatter(),
      if (widget.number) FilteringTextInputFormatter.digitsOnly,
    ],
    decoration: InputDecoration(
      labelText: widget.label,
      errorText: widget.errorText,
      errorMaxLines: 3,
      border: const OutlineInputBorder(),
    ),
    onChanged: widget.onChanged,
  );
}

/// A date field (`yyyy-mm-dd` text) with a date-picker button.
class AcademicDateField extends StatefulWidget {
  const AcademicDateField({
    super.key,
    required this.label,
    required this.initial,
    required this.onChanged,
    required this.pickerKey,
    this.errorText,
    this.enabled = true,
  });

  final String label;
  final String initial;
  final ValueChanged<String> onChanged;
  final Key pickerKey;
  final String? errorText;
  final bool enabled;

  @override
  State<AcademicDateField> createState() => _AcademicDateFieldState();
}

class _AcademicDateFieldState extends State<AcademicDateField> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.initial,
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _pick() async {
    final DateTime now = DateTime.now();
    final DateTime? start = parseDate(_controller.text)?.toDateTime();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: start ?? now,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked == null) {
      return;
    }
    final String text = picked.toDate().toString();
    _controller.text = text;
    widget.onChanged(text);
  }

  @override
  Widget build(BuildContext context) => TextField(
    controller: _controller,
    enabled: widget.enabled,
    keyboardType: TextInputType.datetime,
    inputFormatters: <TextInputFormatter>[
      FilteringTextInputFormatter.allow(RegExp(r'[0-9-]')),
    ],
    decoration: InputDecoration(
      labelText: widget.label,
      hintText: 'yyyy-mm-dd',
      errorText: widget.errorText,
      errorMaxLines: 3,
      border: const OutlineInputBorder(),
      suffixIcon: IconButton(
        key: widget.pickerKey,
        tooltip: Strings.pickDate,
        icon: const Icon(Icons.calendar_today_outlined),
        onPressed: widget.enabled ? _pick : null,
      ),
    ),
    onChanged: widget.onChanged,
  );
}

/// A choice from [options] (id text to label), for ids of the form.
class AcademicDropdown extends StatelessWidget {
  const AcademicDropdown({
    super.key,
    required this.label,
    required this.value,
    required this.options,
    required this.onChanged,
    this.errorText,
    this.enabled = true,
  });

  final String label;
  final String value;
  final Map<String, String> options;
  final ValueChanged<String> onChanged;
  final String? errorText;
  final bool enabled;

  @override
  Widget build(BuildContext context) => DropdownButtonFormField<String>(
    initialValue: options.containsKey(value) ? value : null,
    isExpanded: true,
    decoration: InputDecoration(
      labelText: label,
      errorText: errorText,
      errorMaxLines: 3,
      border: const OutlineInputBorder(),
    ),
    items: <DropdownMenuItem<String>>[
      for (final MapEntry<String, String> o in options.entries)
        DropdownMenuItem<String>(value: o.key, child: Text(o.value)),
    ],
    onChanged: enabled
        ? (String? v) {
            if (v != null) {
              onChanged(v);
            }
          }
        : null,
  );
}

/// Closes the dialog and shows "Saved." once [done].
void closeWhenDone(BuildContext context, bool done) {
  if (!done) {
    return;
  }
  final ScaffoldMessengerState? messenger = ScaffoldMessenger.maybeOf(context);
  Navigator.of(context).pop();
  messenger?.showSnackBar(const SnackBar(content: Text(Strings.saved)));
}
