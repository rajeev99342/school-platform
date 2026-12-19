import 'package:material_ui/material_ui.dart';
import 'package:school_api_client/school_api_client.dart';

import '../../../../core/l10n/strings.dart';
import '../../domain/platform_school_form.dart';

/// Asks to confirm suspending ([suspend] true) or reactivating [school],
/// with an optional reason. Returns the reason (`''` for none), or null
/// when cancelled.
Future<String?> confirmSchoolStatusChange(
  BuildContext context, {
  required PlatformSchool school,
  required bool suspend,
}) => showDialog<String>(
  context: context,
  builder: (BuildContext context) =>
      SchoolStatusDialog(schoolName: school.profile.name, suspend: suspend),
);

class SchoolStatusDialog extends StatefulWidget {
  const SchoolStatusDialog({
    super.key,
    required this.schoolName,
    required this.suspend,
  });

  final String schoolName;
  final bool suspend;

  @override
  State<SchoolStatusDialog> createState() => _SchoolStatusDialogState();
}

class _SchoolStatusDialogState extends State<SchoolStatusDialog> {
  final TextEditingController _reason = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  void _confirm() {
    final String reason = _reason.text;
    final String? error = validateStatusReason(reason);
    if (error != null) {
      setState(() => _error = error);
      return;
    }
    Navigator.of(context).pop(reason);
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(
      widget.suspend
          ? Strings.suspendSchoolTitle(widget.schoolName)
          : Strings.reactivateSchoolTitle(widget.schoolName),
    ),
    content: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 480),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Text(
            widget.suspend
                ? Strings.suspendSchoolBody
                : Strings.reactivateSchoolBody,
          ),
          const SizedBox(height: 16),
          TextField(
            key: const Key('status-reason'),
            controller: _reason,
            maxLines: 3,
            minLines: 1,
            decoration: InputDecoration(
              labelText: Strings.fieldStatusReason,
              helperText: Strings.statusReasonHint,
              errorText: _error,
              errorMaxLines: 3,
              border: const OutlineInputBorder(),
            ),
            onChanged: (_) {
              if (_error != null) {
                setState(() => _error = null);
              }
            },
          ),
        ],
      ),
    ),
    actions: <Widget>[
      TextButton(
        onPressed: () => Navigator.of(context).pop(),
        child: const Text(Strings.cancel),
      ),
      FilledButton(
        key: const Key('status-confirm'),
        onPressed: _confirm,
        child: Text(widget.suspend ? Strings.suspend : Strings.reactivate),
      ),
    ],
  );
}
