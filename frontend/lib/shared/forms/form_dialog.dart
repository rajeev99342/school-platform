import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/strings.dart';

/// Widths from which a form opens as a centred dialog instead of a
/// full-screen one.
const double formDialogBreakpoint = 720;

/// Opens [child] as a dialog: full screen on narrow (mobile) widths, a
/// centred dialog on wide (tablet and web) ones. No route is added.
Future<T?> showFormDialog<T>(BuildContext context, Widget child) {
  final bool wide = MediaQuery.sizeOf(context).width >= formDialogBreakpoint;
  return showDialog<T>(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) => wide
        ? Dialog(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600, maxHeight: 760),
              child: child,
            ),
          )
        : Dialog.fullscreen(child: child),
  );
}

/// Title bar, scrolling body, form message and Cancel/Save actions of a
/// form dialog.
class FormDialogFrame extends StatelessWidget {
  const FormDialogFrame({
    super.key,
    required this.title,
    required this.body,
    required this.canSave,
    required this.saving,
    required this.onSave,
    this.message,
    this.onReload,
    this.saveKey,
    this.saveLabel = Strings.save,
    this.cancelLabel = Strings.cancel,
    this.onCancel,
  });

  final String title;
  final Widget body;
  final bool canSave;
  final bool saving;
  final VoidCallback onSave;

  /// Form-level message (a failed save), shown above the actions.
  final String? message;

  /// Shown next to [message] when a reload is offered (version conflict).
  final VoidCallback? onReload;
  final Key? saveKey;
  final String saveLabel;
  final String cancelLabel;

  /// The secondary action; null closes the dialog.
  final VoidCallback? onCancel;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Material(
      type: MaterialType.transparency,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 20, 8, 8),
            child: Row(
              children: <Widget>[
                Expanded(child: Text(title, style: theme.textTheme.titleLarge)),
                IconButton(
                  tooltip: Strings.cancel,
                  icon: const Icon(Icons.close),
                  onPressed: saving ? null : () => Navigator.of(context).pop(),
                ),
              ],
            ),
          ),
          if (saving) const LinearProgressIndicator(minHeight: 2),
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
              child: body,
            ),
          ),
          if (message != null)
            Container(
              key: const Key('form-message'),
              margin: const EdgeInsets.symmetric(horizontal: 24),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: theme.colorScheme.errorContainer,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: Text(
                      message!,
                      style: TextStyle(
                        color: theme.colorScheme.onErrorContainer,
                      ),
                    ),
                  ),
                  if (onReload != null)
                    TextButton(
                      key: const Key('form-reload'),
                      onPressed: saving ? null : onReload,
                      child: const Text(Strings.reload),
                    ),
                ],
              ),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: <Widget>[
                TextButton(
                  key: const Key('form-cancel'),
                  onPressed: saving
                      ? null
                      : onCancel ?? () => Navigator.of(context).pop(),
                  child: Text(cancelLabel),
                ),
                const SizedBox(width: 12),
                FilledButton(
                  key: saveKey,
                  onPressed: canSave ? onSave : null,
                  child: Text(saveLabel),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Upper-cases text as it is typed (campus codes).
class UpperCaseTextFormatter extends TextInputFormatter {
  const UpperCaseTextFormatter();

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) => newValue.copyWith(text: newValue.text.toUpperCase());
}

/// Lays out form fields in two columns on wide widths, one on narrow.
class AdaptiveFieldGrid extends StatelessWidget {
  const AdaptiveFieldGrid({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (BuildContext context, BoxConstraints constraints) {
      const double gap = 16;
      final bool twoColumns = constraints.maxWidth >= 520;
      final double width = twoColumns
          ? (constraints.maxWidth - gap) / 2
          : constraints.maxWidth;
      return Wrap(
        spacing: gap,
        runSpacing: gap,
        children: <Widget>[
          for (final Widget child in children)
            SizedBox(width: width, child: child),
        ],
      );
    },
  );
}
