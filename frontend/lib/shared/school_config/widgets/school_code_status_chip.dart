import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/strings.dart';

/// "Temporary" while the school code is not finalized, "Permanent" (or
/// "Permanent since" a date with [showDate]) once it is (ADR-029).
class SchoolCodeStatusChip extends StatelessWidget {
  const SchoolCodeStatusChip({
    super.key,
    required this.finalizedAt,
    this.showDate = false,
  });

  final DateTime? finalizedAt;
  final bool showDate;

  @override
  Widget build(BuildContext context) {
    final DateTime? at = finalizedAt;
    final ColorScheme colors = Theme.of(context).colorScheme;
    return Chip(
      avatar: Icon(
        at == null ? Icons.schedule_outlined : Icons.lock_outline,
        size: 16,
      ),
      label: Text(
        at == null
            ? Strings.codeTemporary
            : showDate
            ? Strings.codePermanentSince(at)
            : Strings.codePermanent,
      ),
      backgroundColor: at == null ? colors.tertiaryContainer : null,
      visualDensity: VisualDensity.compact,
    );
  }
}
