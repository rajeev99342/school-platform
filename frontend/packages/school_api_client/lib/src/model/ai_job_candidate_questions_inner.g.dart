// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_job_candidate_questions_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AiJobCandidateQuestionsInner extends AiJobCandidateQuestionsInner {
  @override
  final String? candidateId;
  @override
  final String? questionType;
  @override
  final String? prompt;
  @override
  final BuiltList<String>? options;
  @override
  final String? expectedAnswer;
  @override
  final String? explanation;
  @override
  final String? difficulty;
  @override
  final String? bloomLevel;
  @override
  final int? sourcePage;
  @override
  final num? confidence;

  factory _$AiJobCandidateQuestionsInner(
          [void Function(AiJobCandidateQuestionsInnerBuilder)? updates]) =>
      (AiJobCandidateQuestionsInnerBuilder()..update(updates))._build();

  _$AiJobCandidateQuestionsInner._(
      {this.candidateId,
      this.questionType,
      this.prompt,
      this.options,
      this.expectedAnswer,
      this.explanation,
      this.difficulty,
      this.bloomLevel,
      this.sourcePage,
      this.confidence})
      : super._();
  @override
  AiJobCandidateQuestionsInner rebuild(
          void Function(AiJobCandidateQuestionsInnerBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AiJobCandidateQuestionsInnerBuilder toBuilder() =>
      AiJobCandidateQuestionsInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AiJobCandidateQuestionsInner &&
        candidateId == other.candidateId &&
        questionType == other.questionType &&
        prompt == other.prompt &&
        options == other.options &&
        expectedAnswer == other.expectedAnswer &&
        explanation == other.explanation &&
        difficulty == other.difficulty &&
        bloomLevel == other.bloomLevel &&
        sourcePage == other.sourcePage &&
        confidence == other.confidence;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, candidateId.hashCode);
    _$hash = $jc(_$hash, questionType.hashCode);
    _$hash = $jc(_$hash, prompt.hashCode);
    _$hash = $jc(_$hash, options.hashCode);
    _$hash = $jc(_$hash, expectedAnswer.hashCode);
    _$hash = $jc(_$hash, explanation.hashCode);
    _$hash = $jc(_$hash, difficulty.hashCode);
    _$hash = $jc(_$hash, bloomLevel.hashCode);
    _$hash = $jc(_$hash, sourcePage.hashCode);
    _$hash = $jc(_$hash, confidence.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AiJobCandidateQuestionsInner')
          ..add('candidateId', candidateId)
          ..add('questionType', questionType)
          ..add('prompt', prompt)
          ..add('options', options)
          ..add('expectedAnswer', expectedAnswer)
          ..add('explanation', explanation)
          ..add('difficulty', difficulty)
          ..add('bloomLevel', bloomLevel)
          ..add('sourcePage', sourcePage)
          ..add('confidence', confidence))
        .toString();
  }
}

class AiJobCandidateQuestionsInnerBuilder
    implements
        Builder<AiJobCandidateQuestionsInner,
            AiJobCandidateQuestionsInnerBuilder> {
  _$AiJobCandidateQuestionsInner? _$v;

  String? _candidateId;
  String? get candidateId => _$this._candidateId;
  set candidateId(String? candidateId) => _$this._candidateId = candidateId;

  String? _questionType;
  String? get questionType => _$this._questionType;
  set questionType(String? questionType) => _$this._questionType = questionType;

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

  String? _difficulty;
  String? get difficulty => _$this._difficulty;
  set difficulty(String? difficulty) => _$this._difficulty = difficulty;

  String? _bloomLevel;
  String? get bloomLevel => _$this._bloomLevel;
  set bloomLevel(String? bloomLevel) => _$this._bloomLevel = bloomLevel;

  int? _sourcePage;
  int? get sourcePage => _$this._sourcePage;
  set sourcePage(int? sourcePage) => _$this._sourcePage = sourcePage;

  num? _confidence;
  num? get confidence => _$this._confidence;
  set confidence(num? confidence) => _$this._confidence = confidence;

  AiJobCandidateQuestionsInnerBuilder() {
    AiJobCandidateQuestionsInner._defaults(this);
  }

  AiJobCandidateQuestionsInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _candidateId = $v.candidateId;
      _questionType = $v.questionType;
      _prompt = $v.prompt;
      _options = $v.options?.toBuilder();
      _expectedAnswer = $v.expectedAnswer;
      _explanation = $v.explanation;
      _difficulty = $v.difficulty;
      _bloomLevel = $v.bloomLevel;
      _sourcePage = $v.sourcePage;
      _confidence = $v.confidence;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AiJobCandidateQuestionsInner other) {
    _$v = other as _$AiJobCandidateQuestionsInner;
  }

  @override
  void update(void Function(AiJobCandidateQuestionsInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AiJobCandidateQuestionsInner build() => _build();

  _$AiJobCandidateQuestionsInner _build() {
    _$AiJobCandidateQuestionsInner _$result;
    try {
      _$result = _$v ??
          _$AiJobCandidateQuestionsInner._(
            candidateId: candidateId,
            questionType: questionType,
            prompt: prompt,
            options: _options?.build(),
            expectedAnswer: expectedAnswer,
            explanation: explanation,
            difficulty: difficulty,
            bloomLevel: bloomLevel,
            sourcePage: sourcePage,
            confidence: confidence,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'options';
        _options?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'AiJobCandidateQuestionsInner', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
