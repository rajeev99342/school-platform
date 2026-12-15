//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'question_generation_request_difficulty_mix.g.dart';

/// QuestionGenerationRequestDifficultyMix
///
/// Properties:
/// * [easy] 
/// * [medium] 
/// * [hard] 
@BuiltValue()
abstract class QuestionGenerationRequestDifficultyMix implements Built<QuestionGenerationRequestDifficultyMix, QuestionGenerationRequestDifficultyMixBuilder> {
  @BuiltValueField(wireName: r'easy')
  int? get easy;

  @BuiltValueField(wireName: r'medium')
  int? get medium;

  @BuiltValueField(wireName: r'hard')
  int? get hard;

  QuestionGenerationRequestDifficultyMix._();

  factory QuestionGenerationRequestDifficultyMix([void updates(QuestionGenerationRequestDifficultyMixBuilder b)]) = _$QuestionGenerationRequestDifficultyMix;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(QuestionGenerationRequestDifficultyMixBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<QuestionGenerationRequestDifficultyMix> get serializer => _$QuestionGenerationRequestDifficultyMixSerializer();
}

class _$QuestionGenerationRequestDifficultyMixSerializer implements PrimitiveSerializer<QuestionGenerationRequestDifficultyMix> {
  @override
  final Iterable<Type> types = const [QuestionGenerationRequestDifficultyMix, _$QuestionGenerationRequestDifficultyMix];

  @override
  final String wireName = r'QuestionGenerationRequestDifficultyMix';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    QuestionGenerationRequestDifficultyMix object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.easy != null) {
      yield r'easy';
      yield serializers.serialize(
        object.easy,
        specifiedType: const FullType(int),
      );
    }
    if (object.medium != null) {
      yield r'medium';
      yield serializers.serialize(
        object.medium,
        specifiedType: const FullType(int),
      );
    }
    if (object.hard != null) {
      yield r'hard';
      yield serializers.serialize(
        object.hard,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    QuestionGenerationRequestDifficultyMix object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required QuestionGenerationRequestDifficultyMixBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'easy':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.easy = valueDes;
          break;
        case r'medium':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.medium = valueDes;
          break;
        case r'hard':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.hard = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  QuestionGenerationRequestDifficultyMix deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = QuestionGenerationRequestDifficultyMixBuilder();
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


