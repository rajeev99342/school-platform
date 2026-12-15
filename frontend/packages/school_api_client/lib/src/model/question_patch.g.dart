// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question_patch.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const QuestionPatchStatusEnum _$questionPatchStatusEnum_DRAFT =
    const QuestionPatchStatusEnum._('DRAFT');
const QuestionPatchStatusEnum _$questionPatchStatusEnum_APPROVED =
    const QuestionPatchStatusEnum._('APPROVED');
const QuestionPatchStatusEnum _$questionPatchStatusEnum_ARCHIVED =
    const QuestionPatchStatusEnum._('ARCHIVED');

QuestionPatchStatusEnum _$questionPatchStatusEnumValueOf(String name) {
  switch (name) {
    case 'DRAFT':
      return _$questionPatchStatusEnum_DRAFT;
    case 'APPROVED':
      return _$questionPatchStatusEnum_APPROVED;
    case 'ARCHIVED':
      return _$questionPatchStatusEnum_ARCHIVED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<QuestionPatchStatusEnum> _$questionPatchStatusEnumValues =
    BuiltSet<QuestionPatchStatusEnum>(const <QuestionPatchStatusEnum>[
  _$questionPatchStatusEnum_DRAFT,
  _$questionPatchStatusEnum_APPROVED,
  _$questionPatchStatusEnum_ARCHIVED,
]);

Serializer<QuestionPatchStatusEnum> _$questionPatchStatusEnumSerializer =
    _$QuestionPatchStatusEnumSerializer();

class _$QuestionPatchStatusEnumSerializer
    implements PrimitiveSerializer<QuestionPatchStatusEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'DRAFT': 'DRAFT',
    'APPROVED': 'APPROVED',
    'ARCHIVED': 'ARCHIVED',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'DRAFT': 'DRAFT',
    'APPROVED': 'APPROVED',
    'ARCHIVED': 'ARCHIVED',
  };

  @override
  final Iterable<Type> types = const <Type>[QuestionPatchStatusEnum];
  @override
  final String wireName = 'QuestionPatchStatusEnum';

  @override
  Object serialize(Serializers serializers, QuestionPatchStatusEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  QuestionPatchStatusEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      QuestionPatchStatusEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$QuestionPatch extends QuestionPatch {
  @override
  final String? prompt;
  @override
  final String? expectedAnswer;
  @override
  final String? explanation;
  @override
  final String? difficulty;
  @override
  final num? marks;
  @override
  final QuestionPatchStatusEnum? status;

  factory _$QuestionPatch([void Function(QuestionPatchBuilder)? updates]) =>
      (QuestionPatchBuilder()..update(updates))._build();

  _$QuestionPatch._(
      {this.prompt,
      this.expectedAnswer,
      this.explanation,
      this.difficulty,
      this.marks,
      this.status})
      : super._();
  @override
  QuestionPatch rebuild(void Function(QuestionPatchBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  QuestionPatchBuilder toBuilder() => QuestionPatchBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is QuestionPatch &&
        prompt == other.prompt &&
        expectedAnswer == other.expectedAnswer &&
        explanation == other.explanation &&
        difficulty == other.difficulty &&
        marks == other.marks &&
        status == other.status;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, prompt.hashCode);
    _$hash = $jc(_$hash, expectedAnswer.hashCode);
    _$hash = $jc(_$hash, explanation.hashCode);
    _$hash = $jc(_$hash, difficulty.hashCode);
    _$hash = $jc(_$hash, marks.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'QuestionPatch')
          ..add('prompt', prompt)
          ..add('expectedAnswer', expectedAnswer)
          ..add('explanation', explanation)
          ..add('difficulty', difficulty)
          ..add('marks', marks)
          ..add('status', status))
        .toString();
  }
}

class QuestionPatchBuilder
    implements Builder<QuestionPatch, QuestionPatchBuilder> {
  _$QuestionPatch? _$v;

  String? _prompt;
  String? get prompt => _$this._prompt;
  set prompt(String? prompt) => _$this._prompt = prompt;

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

  num? _marks;
  num? get marks => _$this._marks;
  set marks(num? marks) => _$this._marks = marks;

  QuestionPatchStatusEnum? _status;
  QuestionPatchStatusEnum? get status => _$this._status;
  set status(QuestionPatchStatusEnum? status) => _$this._status = status;

  QuestionPatchBuilder() {
    QuestionPatch._defaults(this);
  }

  QuestionPatchBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _prompt = $v.prompt;
      _expectedAnswer = $v.expectedAnswer;
      _explanation = $v.explanation;
      _difficulty = $v.difficulty;
      _marks = $v.marks;
      _status = $v.status;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(QuestionPatch other) {
    _$v = other as _$QuestionPatch;
  }

  @override
  void update(void Function(QuestionPatchBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  QuestionPatch build() => _build();

  _$QuestionPatch _build() {
    final _$result = _$v ??
        _$QuestionPatch._(
          prompt: prompt,
          expectedAnswer: expectedAnswer,
          explanation: explanation,
          difficulty: difficulty,
          marks: marks,
          status: status,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
