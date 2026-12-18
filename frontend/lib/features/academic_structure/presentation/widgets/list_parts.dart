import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/errors/api_failure.dart';
import '../../../../core/errors/error_messages.dart';
import '../../../../core/l10n/strings.dart';

/// A tab body: a header row with the optional add [action], then the
/// loading, error (with retry), empty or list state of [value]. The last
/// loaded list stays visible while it reloads.
class AsyncListTab<T> extends StatelessWidget {
  const AsyncListTab({
    super.key,
    required this.keyPrefix,
    required this.value,
    required this.emptyText,
    required this.onRetry,
    required this.itemBuilder,
    this.action,
    this.filters,
    this.keepStaleWhileLoading = true,
  });

  /// Prefix of the state keys (`<prefix>-loading`, `-error`, `-empty`).
  final String keyPrefix;
  final AsyncValue<List<T>> value;
  final String emptyText;
  final VoidCallback onRetry;
  final Widget Function(BuildContext context, T item) itemBuilder;
  final Widget? action;
  final Widget? filters;

  /// Keep showing the last loaded rows while a reload runs (false when the
  /// rows depend on a filter that just changed).
  final bool keepStaleWhileLoading;

  @override
  Widget build(BuildContext context) {
    final AsyncValue<List<T>> v = value;
    final List<T>? items = v.value;
    final Widget body;
    if (v.hasError && !v.isLoading) {
      body = _ErrorRetry(
        key: Key('$keyPrefix-error'),
        error: v.error!,
        onRetry: onRetry,
      );
    } else if (items == null || (v.isLoading && !keepStaleWhileLoading)) {
      body = Padding(
        key: Key('$keyPrefix-loading'),
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: const Center(child: CircularProgressIndicator()),
      );
    } else if (items.isEmpty) {
      body = _Message(key: Key('$keyPrefix-empty'), text: emptyText);
    } else {
      body = Column(
        children: <Widget>[
          for (final T item in items) itemBuilder(context, item),
        ],
      );
    }
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 960),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: <Widget>[
            if (action != null)
              Align(alignment: Alignment.centerRight, child: action),
            ?filters,
            body,
          ],
        ),
      ),
    );
  }
}

class _Message extends StatelessWidget {
  const _Message({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 12),
    child: Text(text, style: Theme.of(context).textTheme.bodyLarge),
  );
}

class _ErrorRetry extends StatelessWidget {
  const _ErrorRetry({super.key, required this.error, required this.onRetry});

  final Object error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: <Widget>[
      Text(apiFailureMessage(ApiFailure.from(error))),
      const SizedBox(height: 12),
      FilledButton.tonal(
        onPressed: onRetry,
        child: const Text(Strings.tryAgain),
      ),
    ],
  );
}

/// A compact status or marker label.
class StatusChip extends StatelessWidget {
  const StatusChip(this.label, {super.key});

  final String label;

  @override
  Widget build(BuildContext context) =>
      Chip(label: Text(label), visualDensity: VisualDensity.compact);
}

/// The row menu or a progress indicator while the row's action runs.
class RowMenu<A> extends StatelessWidget {
  const RowMenu({
    super.key,
    required this.busy,
    required this.enabled,
    required this.tooltip,
    required this.actions,
    required this.onSelected,
  });

  final bool busy;
  final bool enabled;
  final String tooltip;

  /// Action and its label.
  final List<(A, String)> actions;
  final ValueChanged<A> onSelected;

  @override
  Widget build(BuildContext context) => busy
      ? const SizedBox.square(
          dimension: 24,
          child: CircularProgressIndicator(strokeWidth: 2),
        )
      : PopupMenuButton<A>(
          tooltip: tooltip,
          enabled: enabled,
          onSelected: onSelected,
          itemBuilder: (BuildContext context) => <PopupMenuEntry<A>>[
            for (final (A, String) a in actions)
              PopupMenuItem<A>(value: a.$1, child: Text(a.$2)),
          ],
        );
}

/// Asks to confirm an archive; true when confirmed.
Future<bool> confirmArchive(
  BuildContext context, {
  required String title,
  required String body,
}) async {
  final bool? ok = await showDialog<bool>(
    context: context,
    builder: (BuildContext context) => AlertDialog(
      title: Text(title),
      content: Text(body),
      actions: <Widget>[
        TextButton(
          key: const Key('confirm-cancel'),
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text(Strings.cancel),
        ),
        FilledButton(
          key: const Key('confirm-archive'),
          onPressed: () => Navigator.of(context).pop(true),
          child: const Text(Strings.archive),
        ),
      ],
    ),
  );
  return ok ?? false;
}
