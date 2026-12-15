// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assessment_attempt_submit.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AssessmentAttemptSubmit extends AssessmentAttemptSubmit {
  @override
  final BuiltList<AssessmentAttemptSubmitAnswersInner> answers;

  factory _$AssessmentAttemptSubmit(
          [void Function(AssessmentAttemptSubmitBuilder)? updates]) =>
      (AssessmentAttemptSubmitBuilder()..update(updates))._build();

  _$AssessmentAttemptSubmit._({required this.answers}) : super._();
  @override
  AssessmentAttemptSubmit rebuild(
          void Function(AssessmentAttemptSubmitBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AssessmentAttemptSubmitBuilder toBuilder() =>
      AssessmentAttemptSubmitBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AssessmentAttemptSubmit && answers == other.answers;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, answers.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AssessmentAttemptSubmit')
          ..add('answers', answers))
        .toString();
  }
}

class AssessmentAttemptSubmitBuilder
    implements
        Builder<AssessmentAttemptSubmit, AssessmentAttemptSubmitBuilder> {
  _$AssessmentAttemptSubmit? _$v;

  ListBuilder<AssessmentAttemptSubmitAnswersInner>? _answers;
  ListBuilder<AssessmentAttemptSubmitAnswersInner> get answers =>
      _$this._answers ??= ListBuilder<AssessmentAttemptSubmitAnswersInner>();
  set answers(ListBuilder<AssessmentAttemptSubmitAnswersInner>? answers) =>
      _$this._answers = answers;

  AssessmentAttemptSubmitBuilder() {
    AssessmentAttemptSubmit._defaults(this);
  }

  AssessmentAttemptSubmitBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _answers = $v.answers.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AssessmentAttemptSubmit other) {
    _$v = other as _$AssessmentAttemptSubmit;
  }

  @override
  void update(void Function(AssessmentAttemptSubmitBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AssessmentAttemptSubmit build() => _build();

  _$AssessmentAttemptSubmit _build() {
    _$AssessmentAttemptSubmit _$result;
    try {
      _$result = _$v ??
          _$AssessmentAttemptSubmit._(
            answers: answers.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'answers';
        answers.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'AssessmentAttemptSubmit', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
