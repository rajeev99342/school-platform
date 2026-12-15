// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assessment_attempt_submit_answers_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AssessmentAttemptSubmitAnswersInner
    extends AssessmentAttemptSubmitAnswersInner {
  @override
  final String questionId;
  @override
  final String? selectedOptionId;
  @override
  final String? answerText;

  factory _$AssessmentAttemptSubmitAnswersInner(
          [void Function(AssessmentAttemptSubmitAnswersInnerBuilder)?
              updates]) =>
      (AssessmentAttemptSubmitAnswersInnerBuilder()..update(updates))._build();

  _$AssessmentAttemptSubmitAnswersInner._(
      {required this.questionId, this.selectedOptionId, this.answerText})
      : super._();
  @override
  AssessmentAttemptSubmitAnswersInner rebuild(
          void Function(AssessmentAttemptSubmitAnswersInnerBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AssessmentAttemptSubmitAnswersInnerBuilder toBuilder() =>
      AssessmentAttemptSubmitAnswersInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AssessmentAttemptSubmitAnswersInner &&
        questionId == other.questionId &&
        selectedOptionId == other.selectedOptionId &&
        answerText == other.answerText;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, questionId.hashCode);
    _$hash = $jc(_$hash, selectedOptionId.hashCode);
    _$hash = $jc(_$hash, answerText.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AssessmentAttemptSubmitAnswersInner')
          ..add('questionId', questionId)
          ..add('selectedOptionId', selectedOptionId)
          ..add('answerText', answerText))
        .toString();
  }
}

class AssessmentAttemptSubmitAnswersInnerBuilder
    implements
        Builder<AssessmentAttemptSubmitAnswersInner,
            AssessmentAttemptSubmitAnswersInnerBuilder> {
  _$AssessmentAttemptSubmitAnswersInner? _$v;

  String? _questionId;
  String? get questionId => _$this._questionId;
  set questionId(String? questionId) => _$this._questionId = questionId;

  String? _selectedOptionId;
  String? get selectedOptionId => _$this._selectedOptionId;
  set selectedOptionId(String? selectedOptionId) =>
      _$this._selectedOptionId = selectedOptionId;

  String? _answerText;
  String? get answerText => _$this._answerText;
  set answerText(String? answerText) => _$this._answerText = answerText;

  AssessmentAttemptSubmitAnswersInnerBuilder() {
    AssessmentAttemptSubmitAnswersInner._defaults(this);
  }

  AssessmentAttemptSubmitAnswersInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _questionId = $v.questionId;
      _selectedOptionId = $v.selectedOptionId;
      _answerText = $v.answerText;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AssessmentAttemptSubmitAnswersInner other) {
    _$v = other as _$AssessmentAttemptSubmitAnswersInner;
  }

  @override
  void update(
      void Function(AssessmentAttemptSubmitAnswersInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AssessmentAttemptSubmitAnswersInner build() => _build();

  _$AssessmentAttemptSubmitAnswersInner _build() {
    final _$result = _$v ??
        _$AssessmentAttemptSubmitAnswersInner._(
          questionId: BuiltValueNullFieldError.checkNotNull(
              questionId, r'AssessmentAttemptSubmitAnswersInner', 'questionId'),
          selectedOptionId: selectedOptionId,
          answerText: answerText,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
