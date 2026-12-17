//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:school_api_client/src/model/question_create_options_inner.dart';
import 'package:built_collection/built_collection.dart';
import 'package:school_api_client/src/model/question_create.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'question.g.dart';

/// Question
///
/// Properties:
/// * [subjectId] - Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
/// * [sourceResourceId] - Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
/// * [questionType] 
/// * [prompt] 
/// * [options] 
/// * [expectedAnswer] 
/// * [explanation] 
/// * [difficulty] 
/// * [bloomLevel] 
/// * [marks] 
/// * [id] - Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
/// * [status] 
/// * [aiGenerated] 
@BuiltValue()
abstract class Question implements QuestionCreate, Built<Question, QuestionBuilder> {
  @BuiltValueField(wireName: r'aiGenerated')
  bool? get aiGenerated;

  /// Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
  @BuiltValueField(wireName: r'id')
  int? get id;

  @BuiltValueField(wireName: r'status')
  String? get status;

  Question._();

  factory Question([void updates(QuestionBuilder b)]) = _$Question;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(QuestionBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<Question> get serializer => _$QuestionSerializer();
}

class _$QuestionSerializer implements PrimitiveSerializer<Question> {
  @override
  final Iterable<Type> types = const [Question, _$Question];

  @override
  final String wireName = r'Question';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Question object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.expectedAnswer != null) {
      yield r'expectedAnswer';
      yield serializers.serialize(
        object.expectedAnswer,
        specifiedType: const FullType(String),
      );
    }
    yield r'marks';
    yield serializers.serialize(
      object.marks,
      specifiedType: const FullType(num),
    );
    if (object.explanation != null) {
      yield r'explanation';
      yield serializers.serialize(
        object.explanation,
        specifiedType: const FullType(String),
      );
    }
    yield r'subjectId';
    yield serializers.serialize(
      object.subjectId,
      specifiedType: const FullType(int),
    );
    if (object.sourceResourceId != null) {
      yield r'sourceResourceId';
      yield serializers.serialize(
        object.sourceResourceId,
        specifiedType: const FullType(int),
      );
    }
    yield r'difficulty';
    yield serializers.serialize(
      object.difficulty,
      specifiedType: const FullType(QuestionCreateDifficultyEnum),
    );
    if (object.bloomLevel != null) {
      yield r'bloomLevel';
      yield serializers.serialize(
        object.bloomLevel,
        specifiedType: const FullType(String),
      );
    }
    if (object.aiGenerated != null) {
      yield r'aiGenerated';
      yield serializers.serialize(
        object.aiGenerated,
        specifiedType: const FullType(bool),
      );
    }
    if (object.options != null) {
      yield r'options';
      yield serializers.serialize(
        object.options,
        specifiedType: const FullType(BuiltList, [FullType(QuestionCreateOptionsInner)]),
      );
    }
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(int),
      );
    }
    yield r'questionType';
    yield serializers.serialize(
      object.questionType,
      specifiedType: const FullType(QuestionCreateQuestionTypeEnum),
    );
    yield r'prompt';
    yield serializers.serialize(
      object.prompt,
      specifiedType: const FullType(String),
    );
    if (object.status != null) {
      yield r'status';
      yield serializers.serialize(
        object.status,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    Question object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required QuestionBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'expectedAnswer':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.expectedAnswer = valueDes;
          break;
        case r'marks':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.marks = valueDes;
          break;
        case r'explanation':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.explanation = valueDes;
          break;
        case r'subjectId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.subjectId = valueDes;
          break;
        case r'sourceResourceId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.sourceResourceId = valueDes;
          break;
        case r'difficulty':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(QuestionCreateDifficultyEnum),
          ) as QuestionCreateDifficultyEnum;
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
        case r'aiGenerated':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.aiGenerated = valueDes;
          break;
        case r'options':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(QuestionCreateOptionsInner)]),
          ) as BuiltList<QuestionCreateOptionsInner>?;
          if (valueDes == null) continue;
          result.options.replace(valueDes);
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.id = valueDes;
          break;
        case r'questionType':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(QuestionCreateQuestionTypeEnum),
          ) as QuestionCreateQuestionTypeEnum;
          result.questionType = valueDes;
          break;
        case r'prompt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.prompt = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.status = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  Question deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = QuestionBuilder();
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


class QuestionQuestionTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'MCQ')
  static const QuestionQuestionTypeEnum MCQ = _$questionQuestionTypeEnum_MCQ;
  @BuiltValueEnumConst(wireName: r'SHORT_ANSWER')
  static const QuestionQuestionTypeEnum SHORT_ANSWER = _$questionQuestionTypeEnum_SHORT_ANSWER;
  @BuiltValueEnumConst(wireName: r'LONG_ANSWER')
  static const QuestionQuestionTypeEnum LONG_ANSWER = _$questionQuestionTypeEnum_LONG_ANSWER;
  @BuiltValueEnumConst(wireName: r'TRUE_FALSE')
  static const QuestionQuestionTypeEnum TRUE_FALSE = _$questionQuestionTypeEnum_TRUE_FALSE;

  static Serializer<QuestionQuestionTypeEnum> get serializer => _$questionQuestionTypeEnumSerializer;

  const QuestionQuestionTypeEnum._(String name): super(name);

  static BuiltSet<QuestionQuestionTypeEnum> get values => _$questionQuestionTypeEnumValues;
  static QuestionQuestionTypeEnum valueOf(String name) => _$questionQuestionTypeEnumValueOf(name);
}

class QuestionDifficultyEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'EASY')
  static const QuestionDifficultyEnum EASY = _$questionDifficultyEnum_EASY;
  @BuiltValueEnumConst(wireName: r'MEDIUM')
  static const QuestionDifficultyEnum MEDIUM = _$questionDifficultyEnum_MEDIUM;
  @BuiltValueEnumConst(wireName: r'HARD')
  static const QuestionDifficultyEnum HARD = _$questionDifficultyEnum_HARD;

  static Serializer<QuestionDifficultyEnum> get serializer => _$questionDifficultyEnumSerializer;

  const QuestionDifficultyEnum._(String name): super(name);

  static BuiltSet<QuestionDifficultyEnum> get values => _$questionDifficultyEnumValues;
  static QuestionDifficultyEnum valueOf(String name) => _$questionDifficultyEnumValueOf(name);
}

