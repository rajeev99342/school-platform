// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_question_review_decisions_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AiQuestionReviewDecisionsInnerDecisionEnum
    _$aiQuestionReviewDecisionsInnerDecisionEnum_APPROVE =
    const AiQuestionReviewDecisionsInnerDecisionEnum._('APPROVE');
const AiQuestionReviewDecisionsInnerDecisionEnum
    _$aiQuestionReviewDecisionsInnerDecisionEnum_EDIT_AND_APPROVE =
    const AiQuestionReviewDecisionsInnerDecisionEnum._('EDIT_AND_APPROVE');
const AiQuestionReviewDecisionsInnerDecisionEnum
    _$aiQuestionReviewDecisionsInnerDecisionEnum_REJECT =
    const AiQuestionReviewDecisionsInnerDecisionEnum._('REJECT');

AiQuestionReviewDecisionsInnerDecisionEnum
    _$aiQuestionReviewDecisionsInnerDecisionEnumValueOf(String name) {
  switch (name) {
    case 'APPROVE':
      return _$aiQuestionReviewDecisionsInnerDecisionEnum_APPROVE;
    case 'EDIT_AND_APPROVE':
      return _$aiQuestionReviewDecisionsInnerDecisionEnum_EDIT_AND_APPROVE;
    case 'REJECT':
      return _$aiQuestionReviewDecisionsInnerDecisionEnum_REJECT;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<AiQuestionReviewDecisionsInnerDecisionEnum>
    _$aiQuestionReviewDecisionsInnerDecisionEnumValues = BuiltSet<
        AiQuestionReviewDecisionsInnerDecisionEnum>(const <AiQuestionReviewDecisionsInnerDecisionEnum>[
  _$aiQuestionReviewDecisionsInnerDecisionEnum_APPROVE,
  _$aiQuestionReviewDecisionsInnerDecisionEnum_EDIT_AND_APPROVE,
  _$aiQuestionReviewDecisionsInnerDecisionEnum_REJECT,
]);

Serializer<AiQuestionReviewDecisionsInnerDecisionEnum>
    _$aiQuestionReviewDecisionsInnerDecisionEnumSerializer =
    _$AiQuestionReviewDecisionsInnerDecisionEnumSerializer();

class _$AiQuestionReviewDecisionsInnerDecisionEnumSerializer
    implements PrimitiveSerializer<AiQuestionReviewDecisionsInnerDecisionEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'APPROVE': 'APPROVE',
    'EDIT_AND_APPROVE': 'EDIT_AND_APPROVE',
    'REJECT': 'REJECT',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'APPROVE': 'APPROVE',
    'EDIT_AND_APPROVE': 'EDIT_AND_APPROVE',
    'REJECT': 'REJECT',
  };

  @override
  final Iterable<Type> types = const <Type>[
    AiQuestionReviewDecisionsInnerDecisionEnum
  ];
  @override
  final String wireName = 'AiQuestionReviewDecisionsInnerDecisionEnum';

  @override
  Object serialize(Serializers serializers,
          AiQuestionReviewDecisionsInnerDecisionEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  AiQuestionReviewDecisionsInnerDecisionEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      AiQuestionReviewDecisionsInnerDecisionEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$AiQuestionReviewDecisionsInner extends AiQuestionReviewDecisionsInner {
  @override
  final String candidateId;
  @override
  final AiQuestionReviewDecisionsInnerDecisionEnum decision;
  @override
  final AiQuestionReviewDecisionsInnerEditedQuestion? editedQuestion;

  factory _$AiQuestionReviewDecisionsInner(
          [void Function(AiQuestionReviewDecisionsInnerBuilder)? updates]) =>
      (AiQuestionReviewDecisionsInnerBuilder()..update(updates))._build();

  _$AiQuestionReviewDecisionsInner._(
      {required this.candidateId, required this.decision, this.editedQuestion})
      : super._();
  @override
  AiQuestionReviewDecisionsInner rebuild(
          void Function(AiQuestionReviewDecisionsInnerBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AiQuestionReviewDecisionsInnerBuilder toBuilder() =>
      AiQuestionReviewDecisionsInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AiQuestionReviewDecisionsInner &&
        candidateId == other.candidateId &&
        decision == other.decision &&
        editedQuestion == other.editedQuestion;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, candidateId.hashCode);
    _$hash = $jc(_$hash, decision.hashCode);
    _$hash = $jc(_$hash, editedQuestion.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AiQuestionReviewDecisionsInner')
          ..add('candidateId', candidateId)
          ..add('decision', decision)
          ..add('editedQuestion', editedQuestion))
        .toString();
  }
}

class AiQuestionReviewDecisionsInnerBuilder
    implements
        Builder<AiQuestionReviewDecisionsInner,
            AiQuestionReviewDecisionsInnerBuilder> {
  _$AiQuestionReviewDecisionsInner? _$v;

  String? _candidateId;
  String? get candidateId => _$this._candidateId;
  set candidateId(String? candidateId) => _$this._candidateId = candidateId;

  AiQuestionReviewDecisionsInnerDecisionEnum? _decision;
  AiQuestionReviewDecisionsInnerDecisionEnum? get decision => _$this._decision;
  set decision(AiQuestionReviewDecisionsInnerDecisionEnum? decision) =>
      _$this._decision = decision;

  AiQuestionReviewDecisionsInnerEditedQuestionBuilder? _editedQuestion;
  AiQuestionReviewDecisionsInnerEditedQuestionBuilder get editedQuestion =>
      _$this._editedQuestion ??=
          AiQuestionReviewDecisionsInnerEditedQuestionBuilder();
  set editedQuestion(
          AiQuestionReviewDecisionsInnerEditedQuestionBuilder?
              editedQuestion) =>
      _$this._editedQuestion = editedQuestion;

  AiQuestionReviewDecisionsInnerBuilder() {
    AiQuestionReviewDecisionsInner._defaults(this);
  }

  AiQuestionReviewDecisionsInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _candidateId = $v.candidateId;
      _decision = $v.decision;
      _editedQuestion = $v.editedQuestion?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AiQuestionReviewDecisionsInner other) {
    _$v = other as _$AiQuestionReviewDecisionsInner;
  }

  @override
  void update(void Function(AiQuestionReviewDecisionsInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AiQuestionReviewDecisionsInner build() => _build();

  _$AiQuestionReviewDecisionsInner _build() {
    _$AiQuestionReviewDecisionsInner _$result;
    try {
      _$result = _$v ??
          _$AiQuestionReviewDecisionsInner._(
            candidateId: BuiltValueNullFieldError.checkNotNull(
                candidateId, r'AiQuestionReviewDecisionsInner', 'candidateId'),
            decision: BuiltValueNullFieldError.checkNotNull(
                decision, r'AiQuestionReviewDecisionsInner', 'decision'),
            editedQuestion: _editedQuestion?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'editedQuestion';
        _editedQuestion?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'AiQuestionReviewDecisionsInner', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
