// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const QuestionQuestionTypeEnum _$questionQuestionTypeEnum_MCQ =
    const QuestionQuestionTypeEnum._('MCQ');
const QuestionQuestionTypeEnum _$questionQuestionTypeEnum_SHORT_ANSWER =
    const QuestionQuestionTypeEnum._('SHORT_ANSWER');
const QuestionQuestionTypeEnum _$questionQuestionTypeEnum_LONG_ANSWER =
    const QuestionQuestionTypeEnum._('LONG_ANSWER');
const QuestionQuestionTypeEnum _$questionQuestionTypeEnum_TRUE_FALSE =
    const QuestionQuestionTypeEnum._('TRUE_FALSE');

QuestionQuestionTypeEnum _$questionQuestionTypeEnumValueOf(String name) {
  switch (name) {
    case 'MCQ':
      return _$questionQuestionTypeEnum_MCQ;
    case 'SHORT_ANSWER':
      return _$questionQuestionTypeEnum_SHORT_ANSWER;
    case 'LONG_ANSWER':
      return _$questionQuestionTypeEnum_LONG_ANSWER;
    case 'TRUE_FALSE':
      return _$questionQuestionTypeEnum_TRUE_FALSE;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<QuestionQuestionTypeEnum> _$questionQuestionTypeEnumValues =
    BuiltSet<QuestionQuestionTypeEnum>(const <QuestionQuestionTypeEnum>[
  _$questionQuestionTypeEnum_MCQ,
  _$questionQuestionTypeEnum_SHORT_ANSWER,
  _$questionQuestionTypeEnum_LONG_ANSWER,
  _$questionQuestionTypeEnum_TRUE_FALSE,
]);

const QuestionDifficultyEnum _$questionDifficultyEnum_EASY =
    const QuestionDifficultyEnum._('EASY');
const QuestionDifficultyEnum _$questionDifficultyEnum_MEDIUM =
    const QuestionDifficultyEnum._('MEDIUM');
const QuestionDifficultyEnum _$questionDifficultyEnum_HARD =
    const QuestionDifficultyEnum._('HARD');

QuestionDifficultyEnum _$questionDifficultyEnumValueOf(String name) {
  switch (name) {
    case 'EASY':
      return _$questionDifficultyEnum_EASY;
    case 'MEDIUM':
      return _$questionDifficultyEnum_MEDIUM;
    case 'HARD':
      return _$questionDifficultyEnum_HARD;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<QuestionDifficultyEnum> _$questionDifficultyEnumValues =
    BuiltSet<QuestionDifficultyEnum>(const <QuestionDifficultyEnum>[
  _$questionDifficultyEnum_EASY,
  _$questionDifficultyEnum_MEDIUM,
  _$questionDifficultyEnum_HARD,
]);

Serializer<QuestionQuestionTypeEnum> _$questionQuestionTypeEnumSerializer =
    _$QuestionQuestionTypeEnumSerializer();
Serializer<QuestionDifficultyEnum> _$questionDifficultyEnumSerializer =
    _$QuestionDifficultyEnumSerializer();

class _$QuestionQuestionTypeEnumSerializer
    implements PrimitiveSerializer<QuestionQuestionTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'MCQ': 'MCQ',
    'SHORT_ANSWER': 'SHORT_ANSWER',
    'LONG_ANSWER': 'LONG_ANSWER',
    'TRUE_FALSE': 'TRUE_FALSE',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'MCQ': 'MCQ',
    'SHORT_ANSWER': 'SHORT_ANSWER',
    'LONG_ANSWER': 'LONG_ANSWER',
    'TRUE_FALSE': 'TRUE_FALSE',
  };

  @override
  final Iterable<Type> types = const <Type>[QuestionQuestionTypeEnum];
  @override
  final String wireName = 'QuestionQuestionTypeEnum';

  @override
  Object serialize(Serializers serializers, QuestionQuestionTypeEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  QuestionQuestionTypeEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      QuestionQuestionTypeEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$QuestionDifficultyEnumSerializer
    implements PrimitiveSerializer<QuestionDifficultyEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'EASY': 'EASY',
    'MEDIUM': 'MEDIUM',
    'HARD': 'HARD',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'EASY': 'EASY',
    'MEDIUM': 'MEDIUM',
    'HARD': 'HARD',
  };

  @override
  final Iterable<Type> types = const <Type>[QuestionDifficultyEnum];
  @override
  final String wireName = 'QuestionDifficultyEnum';

  @override
  Object serialize(Serializers serializers, QuestionDifficultyEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  QuestionDifficultyEnum deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      QuestionDifficultyEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$Question extends Question {
  @override
  final bool? aiGenerated;
  @override
  final String? id;
  @override
  final String? status;
  @override
  final String subjectId;
  @override
  final String? sourceResourceId;
  @override
  final QuestionCreateQuestionTypeEnum questionType;
  @override
  final String prompt;
  @override
  final BuiltList<QuestionCreateOptionsInner>? options;
  @override
  final String? expectedAnswer;
  @override
  final String? explanation;
  @override
  final QuestionCreateDifficultyEnum difficulty;
  @override
  final String? bloomLevel;
  @override
  final num marks;

  factory _$Question([void Function(QuestionBuilder)? updates]) =>
      (QuestionBuilder()..update(updates))._build();

  _$Question._(
      {this.aiGenerated,
      this.id,
      this.status,
      required this.subjectId,
      this.sourceResourceId,
      required this.questionType,
      required this.prompt,
      this.options,
      this.expectedAnswer,
      this.explanation,
      required this.difficulty,
      this.bloomLevel,
      required this.marks})
      : super._();
  @override
  Question rebuild(void Function(QuestionBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  QuestionBuilder toBuilder() => QuestionBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Question &&
        aiGenerated == other.aiGenerated &&
        id == other.id &&
        status == other.status &&
        subjectId == other.subjectId &&
        sourceResourceId == other.sourceResourceId &&
        questionType == other.questionType &&
        prompt == other.prompt &&
        options == other.options &&
        expectedAnswer == other.expectedAnswer &&
        explanation == other.explanation &&
        difficulty == other.difficulty &&
        bloomLevel == other.bloomLevel &&
        marks == other.marks;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, aiGenerated.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, subjectId.hashCode);
    _$hash = $jc(_$hash, sourceResourceId.hashCode);
    _$hash = $jc(_$hash, questionType.hashCode);
    _$hash = $jc(_$hash, prompt.hashCode);
    _$hash = $jc(_$hash, options.hashCode);
    _$hash = $jc(_$hash, expectedAnswer.hashCode);
    _$hash = $jc(_$hash, explanation.hashCode);
    _$hash = $jc(_$hash, difficulty.hashCode);
    _$hash = $jc(_$hash, bloomLevel.hashCode);
    _$hash = $jc(_$hash, marks.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Question')
          ..add('aiGenerated', aiGenerated)
          ..add('id', id)
          ..add('status', status)
          ..add('subjectId', subjectId)
          ..add('sourceResourceId', sourceResourceId)
          ..add('questionType', questionType)
          ..add('prompt', prompt)
          ..add('options', options)
          ..add('expectedAnswer', expectedAnswer)
          ..add('explanation', explanation)
          ..add('difficulty', difficulty)
          ..add('bloomLevel', bloomLevel)
          ..add('marks', marks))
        .toString();
  }
}

class QuestionBuilder
    implements Builder<Question, QuestionBuilder>, QuestionCreateBuilder {
  _$Question? _$v;

  bool? _aiGenerated;
  bool? get aiGenerated => _$this._aiGenerated;
  set aiGenerated(covariant bool? aiGenerated) =>
      _$this._aiGenerated = aiGenerated;

  String? _id;
  String? get id => _$this._id;
  set id(covariant String? id) => _$this._id = id;

  String? _status;
  String? get status => _$this._status;
  set status(covariant String? status) => _$this._status = status;

  String? _subjectId;
  String? get subjectId => _$this._subjectId;
  set subjectId(covariant String? subjectId) => _$this._subjectId = subjectId;

  String? _sourceResourceId;
  String? get sourceResourceId => _$this._sourceResourceId;
  set sourceResourceId(covariant String? sourceResourceId) =>
      _$this._sourceResourceId = sourceResourceId;

  QuestionCreateQuestionTypeEnum? _questionType;
  QuestionCreateQuestionTypeEnum? get questionType => _$this._questionType;
  set questionType(covariant QuestionCreateQuestionTypeEnum? questionType) =>
      _$this._questionType = questionType;

  String? _prompt;
  String? get prompt => _$this._prompt;
  set prompt(covariant String? prompt) => _$this._prompt = prompt;

  ListBuilder<QuestionCreateOptionsInner>? _options;
  ListBuilder<QuestionCreateOptionsInner> get options =>
      _$this._options ??= ListBuilder<QuestionCreateOptionsInner>();
  set options(covariant ListBuilder<QuestionCreateOptionsInner>? options) =>
      _$this._options = options;

  String? _expectedAnswer;
  String? get expectedAnswer => _$this._expectedAnswer;
  set expectedAnswer(covariant String? expectedAnswer) =>
      _$this._expectedAnswer = expectedAnswer;

  String? _explanation;
  String? get explanation => _$this._explanation;
  set explanation(covariant String? explanation) =>
      _$this._explanation = explanation;

  QuestionCreateDifficultyEnum? _difficulty;
  QuestionCreateDifficultyEnum? get difficulty => _$this._difficulty;
  set difficulty(covariant QuestionCreateDifficultyEnum? difficulty) =>
      _$this._difficulty = difficulty;

  String? _bloomLevel;
  String? get bloomLevel => _$this._bloomLevel;
  set bloomLevel(covariant String? bloomLevel) =>
      _$this._bloomLevel = bloomLevel;

  num? _marks;
  num? get marks => _$this._marks;
  set marks(covariant num? marks) => _$this._marks = marks;

  QuestionBuilder() {
    Question._defaults(this);
  }

  QuestionBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _aiGenerated = $v.aiGenerated;
      _id = $v.id;
      _status = $v.status;
      _subjectId = $v.subjectId;
      _sourceResourceId = $v.sourceResourceId;
      _questionType = $v.questionType;
      _prompt = $v.prompt;
      _options = $v.options?.toBuilder();
      _expectedAnswer = $v.expectedAnswer;
      _explanation = $v.explanation;
      _difficulty = $v.difficulty;
      _bloomLevel = $v.bloomLevel;
      _marks = $v.marks;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(covariant Question other) {
    _$v = other as _$Question;
  }

  @override
  void update(void Function(QuestionBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Question build() => _build();

  _$Question _build() {
    _$Question _$result;
    try {
      _$result = _$v ??
          _$Question._(
            aiGenerated: aiGenerated,
            id: id,
            status: status,
            subjectId: BuiltValueNullFieldError.checkNotNull(
                subjectId, r'Question', 'subjectId'),
            sourceResourceId: sourceResourceId,
            questionType: BuiltValueNullFieldError.checkNotNull(
                questionType, r'Question', 'questionType'),
            prompt: BuiltValueNullFieldError.checkNotNull(
                prompt, r'Question', 'prompt'),
            options: _options?.build(),
            expectedAnswer: expectedAnswer,
            explanation: explanation,
            difficulty: BuiltValueNullFieldError.checkNotNull(
                difficulty, r'Question', 'difficulty'),
            bloomLevel: bloomLevel,
            marks: BuiltValueNullFieldError.checkNotNull(
                marks, r'Question', 'marks'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'options';
        _options?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'Question', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
