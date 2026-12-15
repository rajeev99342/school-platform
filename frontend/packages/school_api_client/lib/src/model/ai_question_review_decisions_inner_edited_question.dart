//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'ai_question_review_decisions_inner_edited_question.g.dart';

/// AiQuestionReviewDecisionsInnerEditedQuestion
///
/// Properties:
/// * [prompt] 
/// * [options] 
/// * [expectedAnswer] 
/// * [explanation] 
/// * [marks] 
@BuiltValue()
abstract class AiQuestionReviewDecisionsInnerEditedQuestion implements Built<AiQuestionReviewDecisionsInnerEditedQuestion, AiQuestionReviewDecisionsInnerEditedQuestionBuilder> {
  @BuiltValueField(wireName: r'prompt')
  String? get prompt;

  @BuiltValueField(wireName: r'options')
  BuiltList<String>? get options;

  @BuiltValueField(wireName: r'expectedAnswer')
  String? get expectedAnswer;

  @BuiltValueField(wireName: r'explanation')
  String? get explanation;

  @BuiltValueField(wireName: r'marks')
  num? get marks;

  AiQuestionReviewDecisionsInnerEditedQuestion._();

  factory AiQuestionReviewDecisionsInnerEditedQuestion([void updates(AiQuestionReviewDecisionsInnerEditedQuestionBuilder b)]) = _$AiQuestionReviewDecisionsInnerEditedQuestion;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AiQuestionReviewDecisionsInnerEditedQuestionBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AiQuestionReviewDecisionsInnerEditedQuestion> get serializer => _$AiQuestionReviewDecisionsInnerEditedQuestionSerializer();
}

class _$AiQuestionReviewDecisionsInnerEditedQuestionSerializer implements PrimitiveSerializer<AiQuestionReviewDecisionsInnerEditedQuestion> {
  @override
  final Iterable<Type> types = const [AiQuestionReviewDecisionsInnerEditedQuestion, _$AiQuestionReviewDecisionsInnerEditedQuestion];

  @override
  final String wireName = r'AiQuestionReviewDecisionsInnerEditedQuestion';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AiQuestionReviewDecisionsInnerEditedQuestion object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.prompt != null) {
      yield r'prompt';
      yield serializers.serialize(
        object.prompt,
        specifiedType: const FullType(String),
      );
    }
    if (object.options != null) {
      yield r'options';
      yield serializers.serialize(
        object.options,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.expectedAnswer != null) {
      yield r'expectedAnswer';
      yield serializers.serialize(
        object.expectedAnswer,
        specifiedType: const FullType(String),
      );
    }
    if (object.explanation != null) {
      yield r'explanation';
      yield serializers.serialize(
        object.explanation,
        specifiedType: const FullType(String),
      );
    }
    if (object.marks != null) {
      yield r'marks';
      yield serializers.serialize(
        object.marks,
        specifiedType: const FullType(num),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    AiQuestionReviewDecisionsInnerEditedQuestion object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AiQuestionReviewDecisionsInnerEditedQuestionBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'prompt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.prompt = valueDes;
          break;
        case r'options':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.options.replace(valueDes);
          break;
        case r'expectedAnswer':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.expectedAnswer = valueDes;
          break;
        case r'explanation':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.explanation = valueDes;
          break;
        case r'marks':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.marks = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AiQuestionReviewDecisionsInnerEditedQuestion deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AiQuestionReviewDecisionsInnerEditedQuestionBuilder();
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


