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
/// * [questionId] 
/// * [selectedOptionId] 
/// * [answerText] 
@BuiltValue()
abstract class AssessmentAttemptSubmitAnswersInner implements Built<AssessmentAttemptSubmitAnswersInner, AssessmentAttemptSubmitAnswersInnerBuilder> {
  @BuiltValueField(wireName: r'questionId')
  String get questionId;

  @BuiltValueField(wireName: r'selectedOptionId')
  String? get selectedOptionId;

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
      specifiedType: const FullType(String),
    );
    if (object.selectedOptionId != null) {
      yield r'selectedOptionId';
      yield serializers.serialize(
        object.selectedOptionId,
        specifiedType: const FullType(String),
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
            specifiedType: const FullType(String),
          ) as String;
          result.questionId = valueDes;
          break;
        case r'selectedOptionId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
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


