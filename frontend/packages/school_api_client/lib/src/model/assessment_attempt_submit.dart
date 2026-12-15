//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:school_api_client/src/model/assessment_attempt_submit_answers_inner.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'assessment_attempt_submit.g.dart';

/// AssessmentAttemptSubmit
///
/// Properties:
/// * [answers] 
@BuiltValue()
abstract class AssessmentAttemptSubmit implements Built<AssessmentAttemptSubmit, AssessmentAttemptSubmitBuilder> {
  @BuiltValueField(wireName: r'answers')
  BuiltList<AssessmentAttemptSubmitAnswersInner> get answers;

  AssessmentAttemptSubmit._();

  factory AssessmentAttemptSubmit([void updates(AssessmentAttemptSubmitBuilder b)]) = _$AssessmentAttemptSubmit;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AssessmentAttemptSubmitBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AssessmentAttemptSubmit> get serializer => _$AssessmentAttemptSubmitSerializer();
}

class _$AssessmentAttemptSubmitSerializer implements PrimitiveSerializer<AssessmentAttemptSubmit> {
  @override
  final Iterable<Type> types = const [AssessmentAttemptSubmit, _$AssessmentAttemptSubmit];

  @override
  final String wireName = r'AssessmentAttemptSubmit';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AssessmentAttemptSubmit object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'answers';
    yield serializers.serialize(
      object.answers,
      specifiedType: const FullType(BuiltList, [FullType(AssessmentAttemptSubmitAnswersInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AssessmentAttemptSubmit object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AssessmentAttemptSubmitBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'answers':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(AssessmentAttemptSubmitAnswersInner)]),
          ) as BuiltList<AssessmentAttemptSubmitAnswersInner>;
          result.answers.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AssessmentAttemptSubmit deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AssessmentAttemptSubmitBuilder();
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


