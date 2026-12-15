//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'ai_job_candidate_questions_inner.g.dart';

/// AiJobCandidateQuestionsInner
///
/// Properties:
/// * [candidateId] 
/// * [questionType] 
/// * [prompt] 
/// * [options] 
/// * [expectedAnswer] 
/// * [explanation] 
/// * [difficulty] 
/// * [bloomLevel] 
/// * [sourcePage] 
/// * [confidence] 
@BuiltValue()
abstract class AiJobCandidateQuestionsInner implements Built<AiJobCandidateQuestionsInner, AiJobCandidateQuestionsInnerBuilder> {
  @BuiltValueField(wireName: r'candidateId')
  String? get candidateId;

  @BuiltValueField(wireName: r'questionType')
  String? get questionType;

  @BuiltValueField(wireName: r'prompt')
  String? get prompt;

  @BuiltValueField(wireName: r'options')
  BuiltList<String>? get options;

  @BuiltValueField(wireName: r'expectedAnswer')
  String? get expectedAnswer;

  @BuiltValueField(wireName: r'explanation')
  String? get explanation;

  @BuiltValueField(wireName: r'difficulty')
  String? get difficulty;

  @BuiltValueField(wireName: r'bloomLevel')
  String? get bloomLevel;

  @BuiltValueField(wireName: r'sourcePage')
  int? get sourcePage;

  @BuiltValueField(wireName: r'confidence')
  num? get confidence;

  AiJobCandidateQuestionsInner._();

  factory AiJobCandidateQuestionsInner([void updates(AiJobCandidateQuestionsInnerBuilder b)]) = _$AiJobCandidateQuestionsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AiJobCandidateQuestionsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AiJobCandidateQuestionsInner> get serializer => _$AiJobCandidateQuestionsInnerSerializer();
}

class _$AiJobCandidateQuestionsInnerSerializer implements PrimitiveSerializer<AiJobCandidateQuestionsInner> {
  @override
  final Iterable<Type> types = const [AiJobCandidateQuestionsInner, _$AiJobCandidateQuestionsInner];

  @override
  final String wireName = r'AiJobCandidateQuestionsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AiJobCandidateQuestionsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.candidateId != null) {
      yield r'candidateId';
      yield serializers.serialize(
        object.candidateId,
        specifiedType: const FullType(String),
      );
    }
    if (object.questionType != null) {
      yield r'questionType';
      yield serializers.serialize(
        object.questionType,
        specifiedType: const FullType(String),
      );
    }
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
    if (object.difficulty != null) {
      yield r'difficulty';
      yield serializers.serialize(
        object.difficulty,
        specifiedType: const FullType(String),
      );
    }
    if (object.bloomLevel != null) {
      yield r'bloomLevel';
      yield serializers.serialize(
        object.bloomLevel,
        specifiedType: const FullType(String),
      );
    }
    if (object.sourcePage != null) {
      yield r'sourcePage';
      yield serializers.serialize(
        object.sourcePage,
        specifiedType: const FullType(int),
      );
    }
    if (object.confidence != null) {
      yield r'confidence';
      yield serializers.serialize(
        object.confidence,
        specifiedType: const FullType(num),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    AiJobCandidateQuestionsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AiJobCandidateQuestionsInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'candidateId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.candidateId = valueDes;
          break;
        case r'questionType':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.questionType = valueDes;
          break;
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
        case r'difficulty':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.difficulty = valueDes;
          break;
        case r'bloomLevel':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.bloomLevel = valueDes;
          break;
        case r'sourcePage':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.sourcePage = valueDes;
          break;
        case r'confidence':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.confidence = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AiJobCandidateQuestionsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AiJobCandidateQuestionsInnerBuilder();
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


