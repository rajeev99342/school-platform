//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'assessment_attempt_submit_answers_inner.g.dart';

/// AssessmentAttemptSubmitAnswersInner
///
/// Properties:
/// * [questionId] - Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
/// * [selectedOptionId] - Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
/// * [answerText] 
@BuiltValue()
abstract class AssessmentAttemptSubmitAnswersInner implements Built<AssessmentAttemptSubmitAnswersInner, AssessmentAttemptSubmitAnswersInnerBuilder> {
  /// Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
  @BuiltValueField(wireName: r'questionId')
  int get questionId;

  /// Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
  @BuiltValueField(wireName: r'selectedOptionId')
  int? get selectedOptionId;

  @BuiltValueField(wireName: r'answerText')
  String? get answerText;

  AssessmentAttemptSubmitAnswersInner._();

  factory AssessmentAttemptSubmitAnswersInner([void updates(AssessmentAttemptSubmitAnswersInnerBuilder b)]) = _$AssessmentAttemptSubmitAnswersInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AssessmentAttemptSubmitAnswersInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AssessmentAttemptSubmitAnswersInner> get serializer => _$AssessmentAttemptSubmitAnswersInnerSerializer();
}

class _$AssessmentAttemptSubmitAnswersInnerSerializer implements PrimitiveSerializer<AssessmentAttemptSubmitAnswersInner> {
  @override
  final Iterable<Type> types = const [AssessmentAttemptSubmitAnswersInner, _$AssessmentAttemptSubmitAnswersInner];

  @override
  final String wireName = r'AssessmentAttemptSubmitAnswersInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AssessmentAttemptSubmitAnswersInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'questionId';
    yield serializers.serialize(
      object.questionId,
      specifiedType: const FullType(int),
    );
    if (object.selectedOptionId != null) {
      yield r'selectedOptionId';
      yield serializers.serialize(
        object.selectedOptionId,
        specifiedType: const FullType(int),
      );
    }
    if (object.answerText != null) {
      yield r'answerText';
      yield serializers.serialize(
        object.answerText,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    AssessmentAttemptSubmitAnswersInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AssessmentAttemptSubmitAnswersInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'questionId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.questionId = valueDes;
          break;
        case r'selectedOptionId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.selectedOptionId = valueDes;
          break;
        case r'answerText':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.answerText = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AssessmentAttemptSubmitAnswersInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AssessmentAttemptSubmitAnswersInnerBuilder();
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


