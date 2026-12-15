//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:school_api_client/src/model/ai_question_review_decisions_inner_edited_question.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'ai_question_review_decisions_inner.g.dart';

/// AiQuestionReviewDecisionsInner
///
/// Properties:
/// * [candidateId] 
/// * [decision] 
/// * [editedQuestion] 
@BuiltValue()
abstract class AiQuestionReviewDecisionsInner implements Built<AiQuestionReviewDecisionsInner, AiQuestionReviewDecisionsInnerBuilder> {
  @BuiltValueField(wireName: r'candidateId')
  String get candidateId;

  @BuiltValueField(wireName: r'decision')
  AiQuestionReviewDecisionsInnerDecisionEnum get decision;
  // enum decisionEnum {  APPROVE,  EDIT_AND_APPROVE,  REJECT,  };

  @BuiltValueField(wireName: r'editedQuestion')
  AiQuestionReviewDecisionsInnerEditedQuestion? get editedQuestion;

  AiQuestionReviewDecisionsInner._();

  factory AiQuestionReviewDecisionsInner([void updates(AiQuestionReviewDecisionsInnerBuilder b)]) = _$AiQuestionReviewDecisionsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AiQuestionReviewDecisionsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AiQuestionReviewDecisionsInner> get serializer => _$AiQuestionReviewDecisionsInnerSerializer();
}

class _$AiQuestionReviewDecisionsInnerSerializer implements PrimitiveSerializer<AiQuestionReviewDecisionsInner> {
  @override
  final Iterable<Type> types = const [AiQuestionReviewDecisionsInner, _$AiQuestionReviewDecisionsInner];

  @override
  final String wireName = r'AiQuestionReviewDecisionsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AiQuestionReviewDecisionsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'candidateId';
    yield serializers.serialize(
      object.candidateId,
      specifiedType: const FullType(String),
    );
    yield r'decision';
    yield serializers.serialize(
      object.decision,
      specifiedType: const FullType(AiQuestionReviewDecisionsInnerDecisionEnum),
    );
    if (object.editedQuestion != null) {
      yield r'editedQuestion';
      yield serializers.serialize(
        object.editedQuestion,
        specifiedType: const FullType(AiQuestionReviewDecisionsInnerEditedQuestion),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    AiQuestionReviewDecisionsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AiQuestionReviewDecisionsInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'candidateId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.candidateId = valueDes;
          break;
        case r'decision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(AiQuestionReviewDecisionsInnerDecisionEnum),
          ) as AiQuestionReviewDecisionsInnerDecisionEnum;
          result.decision = valueDes;
          break;
        case r'editedQuestion':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(AiQuestionReviewDecisionsInnerEditedQuestion),
          ) as AiQuestionReviewDecisionsInnerEditedQuestion?;
          if (valueDes == null) continue;
          result.editedQuestion.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AiQuestionReviewDecisionsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AiQuestionReviewDecisionsInnerBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}


class AiQuestionReviewDecisionsInnerDecisionEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'APPROVE')
  static const AiQuestionReviewDecisionsInnerDecisionEnum APPROVE = _$aiQuestionReviewDecisionsInnerDecisionEnum_APPROVE;
  @BuiltValueEnumConst(wireName: r'EDIT_AND_APPROVE')
  static const AiQuestionReviewDecisionsInnerDecisionEnum EDIT_AND_APPROVE = _$aiQuestionReviewDecisionsInnerDecisionEnum_EDIT_AND_APPROVE;
  @BuiltValueEnumConst(wireName: r'REJECT')
  static const AiQuestionReviewDecisionsInnerDecisionEnum REJECT = _$aiQuestionReviewDecisionsInnerDecisionEnum_REJECT;

  static Serializer<AiQuestionReviewDecisionsInnerDecisionEnum> get serializer => _$aiQuestionReviewDecisionsInnerDecisionEnumSerializer;

  const AiQuestionReviewDecisionsInnerDecisionEnum._(String name): super(name);

  static BuiltSet<AiQuestionReviewDecisionsInnerDecisionEnum> get values => _$aiQuestionReviewDecisionsInnerDecisionEnumValues;
  static AiQuestionReviewDecisionsInnerDecisionEnum valueOf(String name) => _$aiQuestionReviewDecisionsInnerDecisionEnumValueOf(name);
}

