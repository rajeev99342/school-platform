// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_question_review_decisions_inner_edited_question.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AiQuestionReviewDecisionsInnerEditedQuestion
    extends AiQuestionReviewDecisionsInnerEditedQuestion {
  @override
  final String? prompt;
  @override
  final BuiltList<String>? options;
  @override
  final String? expectedAnswer;
  @override
  final String? explanation;
  @override
  final num? marks;

  factory _$AiQuestionReviewDecisionsInnerEditedQuestion(
          [void Function(AiQuestionReviewDecisionsInnerEditedQuestionBuilder)?
              updates]) =>
      (AiQuestionReviewDecisionsInnerEditedQuestionBuilder()..update(updates))
          ._build();

  _$AiQuestionReviewDecisionsInnerEditedQuestion._(
      {this.prompt,
      this.options,
      this.expectedAnswer,
      this.explanation,
      this.marks})
      : super._();
  @override
  AiQuestionReviewDecisionsInnerEditedQuestion rebuild(
          void Function(AiQuestionReviewDecisionsInnerEditedQuestionBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AiQuestionReviewDecisionsInnerEditedQuestionBuilder toBuilder() =>
      AiQuestionReviewDecisionsInnerEditedQuestionBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AiQuestionReviewDecisionsInnerEditedQuestion &&
        prompt == other.prompt &&
        options == other.options &&
        expectedAnswer == other.expectedAnswer &&
        explanation == other.explanation &&
        marks == other.marks;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, prompt.hashCode);
    _$hash = $jc(_$hash, options.hashCode);
    _$hash = $jc(_$hash, expectedAnswer.hashCode);
    _$hash = $jc(_$hash, explanation.hashCode);
    _$hash = $jc(_$hash, marks.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'AiQuestionReviewDecisionsInnerEditedQuestion')
          ..add('prompt', prompt)
          ..add('options', options)
          ..add('expectedAnswer', expectedAnswer)
          ..add('explanation', explanation)
          ..add('marks', marks))
        .toString();
  }
}

class AiQuestionReviewDecisionsInnerEditedQuestionBuilder
    implements
        Builder<AiQuestionReviewDecisionsInnerEditedQuestion,
            AiQuestionReviewDecisionsInnerEditedQuestionBuilder> {
  _$AiQuestionReviewDecisionsInnerEditedQuestion? _$v;

  String? _prompt;
  String? get prompt => _$this._prompt;
  set prompt(String? prompt) => _$this._prompt = prompt;

  ListBuilder<String>? _options;
  ListBuilder<String> get options => _$this._options ??= ListBuilder<String>();
  set options(ListBuilder<String>? options) => _$this._options = options;

  String? _expectedAnswer;
  String? get expectedAnswer => _$this._expectedAnswer;
  set expectedAnswer(String? expectedAnswer) =>
      _$this._expectedAnswer = expectedAnswer;

  String? _explanation;
  String? get explanation => _$this._explanation;
  set explanation(String? explanation) => _$this._explanation = explanation;

  num? _marks;
  num? get marks => _$this._marks;
  set marks(num? marks) => _$this._marks = marks;

  AiQuestionReviewDecisionsInnerEditedQuestionBuilder() {
    AiQuestionReviewDecisionsInnerEditedQuestion._defaults(this);
  }

  AiQuestionReviewDecisionsInnerEditedQuestionBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _prompt = $v.prompt;
      _options = $v.options?.toBuilder();
      _expectedAnswer = $v.expectedAnswer;
      _explanation = $v.explanation;
      _marks = $v.marks;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AiQuestionReviewDecisionsInnerEditedQuestion other) {
    _$v = other as _$AiQuestionReviewDecisionsInnerEditedQuestion;
  }

  @override
  void update(
      void Function(AiQuestionReviewDecisionsInnerEditedQuestionBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  AiQuestionReviewDecisionsInnerEditedQuestion build() => _build();

  _$AiQuestionReviewDecisionsInnerEditedQuestion _build() {
    _$AiQuestionReviewDecisionsInnerEditedQuestion _$result;
    try {
      _$result = _$v ??
          _$AiQuestionReviewDecisionsInnerEditedQuestion._(
            prompt: prompt,
            options: _options?.build(),
            expectedAnswer: expectedAnswer,
            explanation: explanation,
            marks: marks,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'options';
        _options?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'AiQuestionReviewDecisionsInnerEditedQuestion',
            _$failedField,
            e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
