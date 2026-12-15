//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'ai_question_review_result.g.dart';

/// AiQuestionReviewResult
///
/// Properties:
/// * [approvedQuestionIds] 
/// * [rejectedCount] 
@BuiltValue()
abstract class AiQuestionReviewResult implements Built<AiQuestionReviewResult, AiQuestionReviewResultBuilder> {
  @BuiltValueField(wireName: r'approvedQuestionIds')
  BuiltList<String>? get approvedQuestionIds;

  @BuiltValueField(wireName: r'rejectedCount')
  int? get rejectedCount;

  AiQuestionReviewResult._();

  factory AiQuestionReviewResult([void updates(AiQuestionReviewResultBuilder b)]) = _$AiQuestionReviewResult;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AiQuestionReviewResultBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AiQuestionReviewResult> get serializer => _$AiQuestionReviewResultSerializer();
}

class _$AiQuestionReviewResultSerializer implements PrimitiveSerializer<AiQuestionReviewResult> {
  @override
  final Iterable<Type> types = const [AiQuestionReviewResult, _$AiQuestionReviewResult];

  @override
  final String wireName = r'AiQuestionReviewResult';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AiQuestionReviewResult object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.approvedQuestionIds != null) {
      yield r'approvedQuestionIds';
      yield serializers.serialize(
        object.approvedQuestionIds,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.rejectedCount != null) {
      yield r'rejectedCount';
      yield serializers.serialize(
        object.rejectedCount,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    AiQuestionReviewResult object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AiQuestionReviewResultBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'approvedQuestionIds':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.approvedQuestionIds.replace(valueDes);
          break;
        case r'rejectedCount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.rejectedCount = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AiQuestionReviewResult deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AiQuestionReviewResultBuilder();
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


