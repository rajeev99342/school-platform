//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:school_api_client/src/model/question_create_options_inner.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'question_create.g.dart';

/// QuestionCreate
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
@BuiltValue(instantiable: false)
abstract class QuestionCreate  {
  /// Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
  @BuiltValueField(wireName: r'subjectId')
  int get subjectId;

  /// Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
  @BuiltValueField(wireName: r'sourceResourceId')
  int? get sourceResourceId;

  @BuiltValueField(wireName: r'questionType')
  QuestionCreateQuestionTypeEnum get questionType;
  // enum questionTypeEnum {  MCQ,  SHORT_ANSWER,  LONG_ANSWER,  TRUE_FALSE,  };

  @BuiltValueField(wireName: r'prompt')
  String get prompt;

  @BuiltValueField(wireName: r'options')
  BuiltList<QuestionCreateOptionsInner>? get options;

  @BuiltValueField(wireName: r'expectedAnswer')
  String? get expectedAnswer;

  @BuiltValueField(wireName: r'explanation')
  String? get explanation;

  @BuiltValueField(wireName: r'difficulty')
  QuestionCreateDifficultyEnum get difficulty;
  // enum difficultyEnum {  EASY,  MEDIUM,  HARD,  };

  @BuiltValueField(wireName: r'bloomLevel')
  String? get bloomLevel;

  @BuiltValueField(wireName: r'marks')
  num get marks;

  @BuiltValueSerializer(custom: true)
  static Serializer<QuestionCreate> get serializer => _$QuestionCreateSerializer();
}

class _$QuestionCreateSerializer implements PrimitiveSerializer<QuestionCreate> {
  @override
  final Iterable<Type> types = const [QuestionCreate];

  @override
  final String wireName = r'QuestionCreate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    QuestionCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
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
    if (object.options != null) {
      yield r'options';
      yield serializers.serialize(
        object.options,
        specifiedType: const FullType(BuiltList, [FullType(QuestionCreateOptionsInner)]),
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
    yield r'marks';
    yield serializers.serialize(
      object.marks,
      specifiedType: const FullType(num),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    QuestionCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  @override
  QuestionCreate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return serializers.deserialize(serialized, specifiedType: FullType($QuestionCreate)) as $QuestionCreate;
  }
}


/// a concrete implementation of [QuestionCreate], since [QuestionCreate] is not instantiable
@BuiltValue(instantiable: true)
abstract class $QuestionCreate implements QuestionCreate, Built<$QuestionCreate, $QuestionCreateBuilder> {
  $QuestionCreate._();

  factory $QuestionCreate([void Function($QuestionCreateBuilder)? updates]) = _$$QuestionCreate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults($QuestionCreateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<$QuestionCreate> get serializer => _$$QuestionCreateSerializer();
}

class _$$QuestionCreateSerializer implements PrimitiveSerializer<$QuestionCreate> {
  @override
  final Iterable<Type> types = const [$QuestionCreate, _$$QuestionCreate];

  @override
  final String wireName = r'$QuestionCreate';

  @override
  Object serialize(
    Serializers serializers,
    $QuestionCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return serializers.serialize(object, specifiedType: FullType(QuestionCreate))!;
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required QuestionCreateBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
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
        case r'options':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(QuestionCreateOptionsInner)]),
          ) as BuiltList<QuestionCreateOptionsInner>?;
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
        case r'marks':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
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
  $QuestionCreate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = $QuestionCreateBuilder();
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

class QuestionCreateQuestionTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'MCQ')
  static const QuestionCreateQuestionTypeEnum MCQ = _$questionCreateQuestionTypeEnum_MCQ;
  @BuiltValueEnumConst(wireName: r'SHORT_ANSWER')
  static const QuestionCreateQuestionTypeEnum SHORT_ANSWER = _$questionCreateQuestionTypeEnum_SHORT_ANSWER;
  @BuiltValueEnumConst(wireName: r'LONG_ANSWER')
  static const QuestionCreateQuestionTypeEnum LONG_ANSWER = _$questionCreateQuestionTypeEnum_LONG_ANSWER;
  @BuiltValueEnumConst(wireName: r'TRUE_FALSE')
  static const QuestionCreateQuestionTypeEnum TRUE_FALSE = _$questionCreateQuestionTypeEnum_TRUE_FALSE;

  static Serializer<QuestionCreateQuestionTypeEnum> get serializer => _$questionCreateQuestionTypeEnumSerializer;

  const QuestionCreateQuestionTypeEnum._(String name): super(name);

  static BuiltSet<QuestionCreateQuestionTypeEnum> get values => _$questionCreateQuestionTypeEnumValues;
  static QuestionCreateQuestionTypeEnum valueOf(String name) => _$questionCreateQuestionTypeEnumValueOf(name);
}

class QuestionCreateDifficultyEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'EASY')
  static const QuestionCreateDifficultyEnum EASY = _$questionCreateDifficultyEnum_EASY;
  @BuiltValueEnumConst(wireName: r'MEDIUM')
  static const QuestionCreateDifficultyEnum MEDIUM = _$questionCreateDifficultyEnum_MEDIUM;
  @BuiltValueEnumConst(wireName: r'HARD')
  static const QuestionCreateDifficultyEnum HARD = _$questionCreateDifficultyEnum_HARD;

  static Serializer<QuestionCreateDifficultyEnum> get serializer => _$questionCreateDifficultyEnumSerializer;

  const QuestionCreateDifficultyEnum._(String name): super(name);

  static BuiltSet<QuestionCreateDifficultyEnum> get values => _$questionCreateDifficultyEnumValues;
  static QuestionCreateDifficultyEnum valueOf(String name) => _$questionCreateDifficultyEnumValueOf(name);
}

