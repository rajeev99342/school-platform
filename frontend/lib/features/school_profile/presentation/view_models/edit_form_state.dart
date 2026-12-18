import 'package:flutter/foundation.dart';

import '../../../../core/errors/api_failure.dart';
import '../../../../core/errors/error_messages.dart';

/// Immutable state shared by the profile and campus edit forms: the field
/// text, client and server field errors, and the save progress.
@immutable
class EditFormState {
  const EditFormState({
    required this.values,
    this.clientErrors = const <String, String>{},
    this.serverErrors = const <String, String>{},
    this.submitted = false,
    this.saving = false,
    this.failure,
    this.failureMessage,
    this.done = false,
  });

  /// Field text keyed by request-body path.
  final Map<String, String> values;

  /// Errors of the client-side rules (after the first save attempt).
  final Map<String, String> clientErrors;

  /// Field errors returned by the server; one is dropped when its field
  /// changes.
  final Map<String, String> serverErrors;

  /// Save was attempted once: client rules now run on every change.
  final bool submitted;
  final bool saving;

  /// The last failed save or reload.
  final ApiFailure? failure;

  /// A client string chosen by the view model for [failure] (for example a
  /// campus state conflict); null uses the fixed string of its kind. The
  /// server's `detail` is never shown (ADR-022).
  final String? failureMessage;

  /// Saved: the form can close.
  final bool done;

  String value(String field) => values[field] ?? '';

  /// The error shown under [field]: a client error wins over a server one.
  String? errorFor(String field) => clientErrors[field] ?? serverErrors[field];

  /// The message shown above the actions, if any.
  String? get formMessage {
    final ApiFailure? f = failure;
    return f == null ? null : failureMessage ?? apiFailureMessage(f);
  }

  /// A stale version (or a vanished item): offer a reload.
  bool get offerReload =>
      failure?.kind == ApiFailureKind.versionConflict ||
      failure?.kind == ApiFailureKind.notFound;

  EditFormState copyWith({
    Map<String, String>? values,
    Map<String, String>? clientErrors,
    Map<String, String>? serverErrors,
    bool? submitted,
    bool? saving,
    ApiFailure? Function()? failure,
    String? failureMessage,
    bool? done,
  }) => EditFormState(
    values: values ?? this.values,
    clientErrors: clientErrors ?? this.clientErrors,
    serverErrors: serverErrors ?? this.serverErrors,
    submitted: submitted ?? this.submitted,
    saving: saving ?? this.saving,
    failure: failure == null ? this.failure : failure(),
    // A new (or cleared) failure drops the old message.
    failureMessage: failure == null ? this.failureMessage : failureMessage,
    done: done ?? this.done,
  );

  /// [field] set to [text]; its server error is dropped, and the client
  /// rules re-run through [validate] once a save was attempted.
  EditFormState changed(
    String field,
    String text,
    Map<String, String> Function(Map<String, String> values) validate,
  ) {
    final Map<String, String> next = Map<String, String>.unmodifiable(
      <String, String>{...values, field: text},
    );
    return copyWith(
      values: next,
      serverErrors: Map<String, String>.unmodifiable(
        <String, String>{...serverErrors}..remove(field),
      ),
      clientErrors: submitted ? validate(next) : clientErrors,
    );
  }

  /// A failed save: field errors on the fields of the form (unknown paths
  /// only show the form message).
  EditFormState failed(
    ApiFailure failure, {
    Map<String, String>? fields,
    String? message,
  }) => copyWith(
    saving: false,
    failure: () => failure,
    failureMessage: message,
    serverErrors: Map<String, String>.unmodifiable(<String, String>{
      for (final MapEntry<String, String> e
          in (fields ?? failure.fieldErrors).entries)
        if (values.containsKey(e.key)) e.key: e.value,
    }),
  );
}
