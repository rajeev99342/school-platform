//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:school_api_client/src/model/ai_question_review_decisions_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'ai_question_review.g.dart';

/// AiQuestionReview
///
/// Properties:
/// * [decisions] 
@BuiltValue()
abstract class AiQuestionReview implements Built<AiQuestionReview, AiQuestionReviewBuilder> {
  @BuiltValueField(wireName: r'decisions')
  BuiltList<AiQuestionReviewDecisionsInner> get decisions;

  AiQuestionReview._();

  factory AiQuestionReview([void updates(AiQuestionReviewBuilder b)]) = _$AiQuestionReview;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AiQuestionReviewBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AiQuestionReview> get serializer => _$AiQuestionReviewSerializer();
}

class _$AiQuestionReviewSerializer implements PrimitiveSerializer<AiQuestionReview> {
  @override
  final Iterable<Type> types = const [AiQuestionReview, _$AiQuestionReview];

  @override
  final String wireName = r'AiQuestionReview';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AiQuestionReview object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'decisions';
    yield serializers.serialize(
      object.decisions,
      specifiedType: const FullType(BuiltList, [FullType(AiQuestionReviewDecisionsInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AiQuestionReview object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AiQuestionReviewBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'decisions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(AiQuestionReviewDecisionsInner)]),
          ) as BuiltList<AiQuestionReviewDecisionsInner>;
          result.decisions.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AiQuestionReview deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AiQuestionReviewBuilder();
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


