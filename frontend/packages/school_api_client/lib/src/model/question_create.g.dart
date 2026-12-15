// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question_create.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const QuestionCreateQuestionTypeEnum _$questionCreateQuestionTypeEnum_MCQ =
    const QuestionCreateQuestionTypeEnum._('MCQ');
const QuestionCreateQuestionTypeEnum
    _$questionCreateQuestionTypeEnum_SHORT_ANSWER =
    const QuestionCreateQuestionTypeEnum._('SHORT_ANSWER');
const QuestionCreateQuestionTypeEnum
    _$questionCreateQuestionTypeEnum_LONG_ANSWER =
    const QuestionCreateQuestionTypeEnum._('LONG_ANSWER');
const QuestionCreateQuestionTypeEnum
    _$questionCreateQuestionTypeEnum_TRUE_FALSE =
    const QuestionCreateQuestionTypeEnum._('TRUE_FALSE');

QuestionCreateQuestionTypeEnum _$questionCreateQuestionTypeEnumValueOf(
    String name) {
  switch (name) {
    case 'MCQ':
      return _$questionCreateQuestionTypeEnum_MCQ;
    case 'SHORT_ANSWER':
      return _$questionCreateQuestionTypeEnum_SHORT_ANSWER;
    case 'LONG_ANSWER':
      return _$questionCreateQuestionTypeEnum_LONG_ANSWER;
    case 'TRUE_FALSE':
      return _$questionCreateQuestionTypeEnum_TRUE_FALSE;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<QuestionCreateQuestionTypeEnum>
    _$questionCreateQuestionTypeEnumValues = BuiltSet<
        QuestionCreateQuestionTypeEnum>(const <QuestionCreateQuestionTypeEnum>[
  _$questionCreateQuestionTypeEnum_MCQ,
  _$questionCreateQuestionTypeEnum_SHORT_ANSWER,
  _$questionCreateQuestionTypeEnum_LONG_ANSWER,
  _$questionCreateQuestionTypeEnum_TRUE_FALSE,
]);

const QuestionCreateDifficultyEnum _$questionCreateDifficultyEnum_EASY =
    const QuestionCreateDifficultyEnum._('EASY');
const QuestionCreateDifficultyEnum _$questionCreateDifficultyEnum_MEDIUM =
    const QuestionCreateDifficultyEnum._('MEDIUM');
const QuestionCreateDifficultyEnum _$questionCreateDifficultyEnum_HARD =
    const QuestionCreateDifficultyEnum._('HARD');

QuestionCreateDifficultyEnum _$questionCreateDifficultyEnumValueOf(
    String name) {
  switch (name) {
    case 'EASY':
      return _$questionCreateDifficultyEnum_EASY;
    case 'MEDIUM':
      return _$questionCreateDifficultyEnum_MEDIUM;
    case 'HARD':
      return _$questionCreateDifficultyEnum_HARD;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<QuestionCreateDifficultyEnum>
    _$questionCreateDifficultyEnumValues =
    BuiltSet<QuestionCreateDifficultyEnum>(const <QuestionCreateDifficultyEnum>[
  _$questionCreateDifficultyEnum_EASY,
  _$questionCreateDifficultyEnum_MEDIUM,
  _$questionCreateDifficultyEnum_HARD,
]);

Serializer<QuestionCreateQuestionTypeEnum>
    _$questionCreateQuestionTypeEnumSerializer =
    _$QuestionCreateQuestionTypeEnumSerializer();
Serializer<QuestionCreateDifficultyEnum>
    _$questionCreateDifficultyEnumSerializer =
    _$QuestionCreateDifficultyEnumSerializer();

class _$QuestionCreateQuestionTypeEnumSerializer
    implements PrimitiveSerializer<QuestionCreateQuestionTypeEnum> {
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
  final Iterable<Type> types = const <Type>[QuestionCreateQuestionTypeEnum];
  @override
  final String wireName = 'QuestionCreateQuestionTypeEnum';

  @override
  Object serialize(
          Serializers serializers, QuestionCreateQuestionTypeEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  QuestionCreateQuestionTypeEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      QuestionCreateQuestionTypeEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$QuestionCreateDifficultyEnumSerializer
    implements PrimitiveSerializer<QuestionCreateDifficultyEnum> {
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
  final Iterable<Type> types = const <Type>[QuestionCreateDifficultyEnum];
  @override
  final String wireName = 'QuestionCreateDifficultyEnum';

  @override
  Object serialize(Serializers serializers, QuestionCreateDifficultyEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  QuestionCreateDifficultyEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      QuestionCreateDifficultyEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

abstract class QuestionCreateBuilder {
  void replace(QuestionCreate other);
  void update(void Function(QuestionCreateBuilder) updates);
  String? get subjectId;
  set subjectId(String? subjectId);

  String? get sourceResourceId;
  set sourceResourceId(String? sourceResourceId);

  QuestionCreateQuestionTypeEnum? get questionType;
  set questionType(QuestionCreateQuestionTypeEnum? questionType);

  String? get prompt;
  set prompt(String? prompt);

  ListBuilder<QuestionCreateOptionsInner> get options;
  set options(ListBuilder<QuestionCreateOptionsInner>? options);

  String? get expectedAnswer;
  set expectedAnswer(String? expectedAnswer);

  String? get explanation;
  set explanation(String? explanation);

  QuestionCreateDifficultyEnum? get difficulty;
  set difficulty(QuestionCreateDifficultyEnum? difficulty);

  String? get bloomLevel;
  set bloomLevel(String? bloomLevel);

  num? get marks;
  set marks(num? marks);
}

class _$$QuestionCreate extends $QuestionCreate {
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

  factory _$$QuestionCreate([void Function($QuestionCreateBuilder)? updates]) =>
      ($QuestionCreateBuilder()..update(updates))._build();

  _$$QuestionCreate._(
      {required this.subjectId,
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
  $QuestionCreate rebuild(void Function($QuestionCreateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  $QuestionCreateBuilder toBuilder() => $QuestionCreateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is $QuestionCreate &&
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
    return (newBuiltValueToStringHelper(r'$QuestionCreate')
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

class $QuestionCreateBuilder
    implements
        Builder<$QuestionCreate, $QuestionCreateBuilder>,
        QuestionCreateBuilder {
  _$$QuestionCreate? _$v;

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

  $QuestionCreateBuilder() {
    $QuestionCreate._defaults(this);
  }

  $QuestionCreateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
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
  void replace(covariant $QuestionCreate other) {
    _$v = other as _$$QuestionCreate;
  }

  @override
  void update(void Function($QuestionCreateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  $QuestionCreate build() => _build();

  _$$QuestionCreate _build() {
    _$$QuestionCreate _$result;
    try {
      _$result = _$v ??
          _$$QuestionCreate._(
            subjectId: BuiltValueNullFieldError.checkNotNull(
                subjectId, r'$QuestionCreate', 'subjectId'),
            sourceResourceId: sourceResourceId,
            questionType: BuiltValueNullFieldError.checkNotNull(
                questionType, r'$QuestionCreate', 'questionType'),
            prompt: BuiltValueNullFieldError.checkNotNull(
                prompt, r'$QuestionCreate', 'prompt'),
            options: _options?.build(),
            expectedAnswer: expectedAnswer,
            explanation: explanation,
            difficulty: BuiltValueNullFieldError.checkNotNull(
                difficulty, r'$QuestionCreate', 'difficulty'),
            bloomLevel: bloomLevel,
            marks: BuiltValueNullFieldError.checkNotNull(
                marks, r'$QuestionCreate', 'marks'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'options';
        _options?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'$QuestionCreate', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
