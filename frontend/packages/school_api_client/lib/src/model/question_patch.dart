//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'question_patch.g.dart';

/// QuestionPatch
///
/// Properties:
/// * [prompt] 
/// * [expectedAnswer] 
/// * [explanation] 
/// * [difficulty] 
/// * [marks] 
/// * [status] 
@BuiltValue()
abstract class QuestionPatch implements Built<QuestionPatch, QuestionPatchBuilder> {
  @BuiltValueField(wireName: r'prompt')
  String? get prompt;

  @BuiltValueField(wireName: r'expectedAnswer')
  String? get expectedAnswer;

  @BuiltValueField(wireName: r'explanation')
  String? get explanation;

  @BuiltValueField(wireName: r'difficulty')
  String? get difficulty;

  @BuiltValueField(wireName: r'marks')
  num? get marks;

  @BuiltValueField(wireName: r'status')
  QuestionPatchStatusEnum? get status;
  // enum statusEnum {  DRAFT,  APPROVED,  ARCHIVED,  };

  QuestionPatch._();

  factory QuestionPatch([void updates(QuestionPatchBuilder b)]) = _$QuestionPatch;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(QuestionPatchBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<QuestionPatch> get serializer => _$QuestionPatchSerializer();
}

class _$QuestionPatchSerializer implements PrimitiveSerializer<QuestionPatch> {
  @override
  final Iterable<Type> types = const [QuestionPatch, _$QuestionPatch];

  @override
  final String wireName = r'QuestionPatch';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    QuestionPatch object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.prompt != null) {
      yield r'prompt';
      yield serializers.serialize(
        object.prompt,
        specifiedType: const FullType(String),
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
    if (object.marks != null) {
      yield r'marks';
      yield serializers.serialize(
        object.marks,
        specifiedType: const FullType(num),
      );
    }
    if (object.status != null) {
      yield r'status';
      yield serializers.serialize(
        object.status,
        specifiedType: const FullType(QuestionPatchStatusEnum),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    QuestionPatch object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required QuestionPatchBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'prompt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.prompt = valueDes;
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
        case r'marks':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.marks = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(QuestionPatchStatusEnum),
          ) as QuestionPatchStatusEnum?;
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
  QuestionPatch deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = QuestionPatchBuilder();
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


class QuestionPatchStatusEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'DRAFT')
  static const QuestionPatchStatusEnum DRAFT = _$questionPatchStatusEnum_DRAFT;
  @BuiltValueEnumConst(wireName: r'APPROVED')
  static const QuestionPatchStatusEnum APPROVED = _$questionPatchStatusEnum_APPROVED;
  @BuiltValueEnumConst(wireName: r'ARCHIVED')
  static const QuestionPatchStatusEnum ARCHIVED = _$questionPatchStatusEnum_ARCHIVED;

  static Serializer<QuestionPatchStatusEnum> get serializer => _$questionPatchStatusEnumSerializer;

  const QuestionPatchStatusEnum._(String name): super(name);

  static BuiltSet<QuestionPatchStatusEnum> get values => _$questionPatchStatusEnumValues;
  static QuestionPatchStatusEnum valueOf(String name) => _$questionPatchStatusEnumValueOf(name);
}

