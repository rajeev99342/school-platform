//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'question_generation_request_question_counts.g.dart';

/// QuestionGenerationRequestQuestionCounts
///
/// Properties:
/// * [mcq] 
/// * [shortAnswer] 
/// * [longAnswer] 
@BuiltValue()
abstract class QuestionGenerationRequestQuestionCounts implements Built<QuestionGenerationRequestQuestionCounts, QuestionGenerationRequestQuestionCountsBuilder> {
  @BuiltValueField(wireName: r'mcq')
  int? get mcq;

  @BuiltValueField(wireName: r'shortAnswer')
  int? get shortAnswer;

  @BuiltValueField(wireName: r'longAnswer')
  int? get longAnswer;

  QuestionGenerationRequestQuestionCounts._();

  factory QuestionGenerationRequestQuestionCounts([void updates(QuestionGenerationRequestQuestionCountsBuilder b)]) = _$QuestionGenerationRequestQuestionCounts;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(QuestionGenerationRequestQuestionCountsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<QuestionGenerationRequestQuestionCounts> get serializer => _$QuestionGenerationRequestQuestionCountsSerializer();
}

class _$QuestionGenerationRequestQuestionCountsSerializer implements PrimitiveSerializer<QuestionGenerationRequestQuestionCounts> {
  @override
  final Iterable<Type> types = const [QuestionGenerationRequestQuestionCounts, _$QuestionGenerationRequestQuestionCounts];

  @override
  final String wireName = r'QuestionGenerationRequestQuestionCounts';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    QuestionGenerationRequestQuestionCounts object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.mcq != null) {
      yield r'mcq';
      yield serializers.serialize(
        object.mcq,
        specifiedType: const FullType(int),
      );
    }
    if (object.shortAnswer != null) {
      yield r'shortAnswer';
      yield serializers.serialize(
        object.shortAnswer,
        specifiedType: const FullType(int),
      );
    }
    if (object.longAnswer != null) {
      yield r'longAnswer';
      yield serializers.serialize(
        object.longAnswer,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    QuestionGenerationRequestQuestionCounts object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required QuestionGenerationRequestQuestionCountsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'mcq':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.mcq = valueDes;
          break;
        case r'shortAnswer':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.shortAnswer = valueDes;
          break;
        case r'longAnswer':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.longAnswer = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  QuestionGenerationRequestQuestionCounts deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = QuestionGenerationRequestQuestionCountsBuilder();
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


