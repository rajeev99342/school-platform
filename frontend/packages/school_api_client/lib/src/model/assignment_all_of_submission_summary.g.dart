// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assignment_all_of_submission_summary.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AssignmentAllOfSubmissionSummary
    extends AssignmentAllOfSubmissionSummary {
  @override
  final int? submitted;
  @override
  final int? pending;

  factory _$AssignmentAllOfSubmissionSummary(
          [void Function(AssignmentAllOfSubmissionSummaryBuilder)? updates]) =>
      (AssignmentAllOfSubmissionSummaryBuilder()..update(updates))._build();

  _$AssignmentAllOfSubmissionSummary._({this.submitted, this.pending})
      : super._();
  @override
  AssignmentAllOfSubmissionSummary rebuild(
          void Function(AssignmentAllOfSubmissionSummaryBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AssignmentAllOfSubmissionSummaryBuilder toBuilder() =>
      AssignmentAllOfSubmissionSummaryBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AssignmentAllOfSubmissionSummary &&
        submitted == other.submitted &&
        pending == other.pending;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, submitted.hashCode);
    _$hash = $jc(_$hash, pending.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AssignmentAllOfSubmissionSummary')
          ..add('submitted', submitted)
          ..add('pending', pending))
        .toString();
  }
}

class AssignmentAllOfSubmissionSummaryBuilder
    implements
        Builder<AssignmentAllOfSubmissionSummary,
            AssignmentAllOfSubmissionSummaryBuilder> {
  _$AssignmentAllOfSubmissionSummary? _$v;

  int? _submitted;
  int? get submitted => _$this._submitted;
  set submitted(int? submitted) => _$this._submitted = submitted;

  int? _pending;
  int? get pending => _$this._pending;
  set pending(int? pending) => _$this._pending = pending;

  AssignmentAllOfSubmissionSummaryBuilder() {
    AssignmentAllOfSubmissionSummary._defaults(this);
  }

  AssignmentAllOfSubmissionSummaryBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _submitted = $v.submitted;
      _pending = $v.pending;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AssignmentAllOfSubmissionSummary other) {
    _$v = other as _$AssignmentAllOfSubmissionSummary;
  }

  @override
  void update(void Function(AssignmentAllOfSubmissionSummaryBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AssignmentAllOfSubmissionSummary build() => _build();

  _$AssignmentAllOfSubmissionSummary _build() {
    final _$result = _$v ??
        _$AssignmentAllOfSubmissionSummary._(
          submitted: submitted,
          pending: pending,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
