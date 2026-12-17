//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'assessment_create.g.dart';

/// AssessmentCreate
///
/// Properties:
/// * [teachingAssignmentId] - Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
/// * [title] 
/// * [instructions] 
/// * [assessmentType] 
/// * [startsAt] 
/// * [endsAt] 
/// * [durationMinutes] 
/// * [totalMarks] 
/// * [questionIds] 
@BuiltValue(instantiable: false)
abstract class AssessmentCreate  {
  /// Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
  @BuiltValueField(wireName: r'teachingAssignmentId')
  int get teachingAssignmentId;

  @BuiltValueField(wireName: r'title')
  String get title;

  @BuiltValueField(wireName: r'instructions')
  String? get instructions;

  @BuiltValueField(wireName: r'assessmentType')
  AssessmentCreateAssessmentTypeEnum? get assessmentType;
  // enum assessmentTypeEnum {  QUIZ,  UNIT_TEST,  EXAM,  PRACTICE,  };

  @BuiltValueField(wireName: r'startsAt')
  DateTime? get startsAt;

  @BuiltValueField(wireName: r'endsAt')
  DateTime? get endsAt;

  @BuiltValueField(wireName: r'durationMinutes')
  int? get durationMinutes;

  @BuiltValueField(wireName: r'totalMarks')
  num get totalMarks;

  @BuiltValueField(wireName: r'questionIds')
  BuiltList<int> get questionIds;

  @BuiltValueSerializer(custom: true)
  static Serializer<AssessmentCreate> get serializer => _$AssessmentCreateSerializer();
}

class _$AssessmentCreateSerializer implements PrimitiveSerializer<AssessmentCreate> {
  @override
  final Iterable<Type> types = const [AssessmentCreate];

  @override
  final String wireName = r'AssessmentCreate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AssessmentCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'teachingAssignmentId';
    yield serializers.serialize(
      object.teachingAssignmentId,
      specifiedType: const FullType(int),
    );
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    if (object.instructions != null) {
      yield r'instructions';
      yield serializers.serialize(
        object.instructions,
        specifiedType: const FullType(String),
      );
    }
    if (object.assessmentType != null) {
      yield r'assessmentType';
      yield serializers.serialize(
        object.assessmentType,
        specifiedType: const FullType(AssessmentCreateAssessmentTypeEnum),
      );
    }
    if (object.startsAt != null) {
      yield r'startsAt';
      yield serializers.serialize(
        object.startsAt,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.endsAt != null) {
      yield r'endsAt';
      yield serializers.serialize(
        object.endsAt,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.durationMinutes != null) {
      yield r'durationMinutes';
      yield serializers.serialize(
        object.durationMinutes,
        specifiedType: const FullType(int),
      );
    }
    yield r'totalMarks';
    yield serializers.serialize(
      object.totalMarks,
      specifiedType: const FullType(num),
    );
    yield r'questionIds';
    yield serializers.serialize(
      object.questionIds,
      specifiedType: const FullType(BuiltList, [FullType(int)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AssessmentCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  @override
  AssessmentCreate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return serializers.deserialize(serialized, specifiedType: FullType($AssessmentCreate)) as $AssessmentCreate;
  }
}


/// a concrete implementation of [AssessmentCreate], since [AssessmentCreate] is not instantiable
@BuiltValue(instantiable: true)
abstract class $AssessmentCreate implements AssessmentCreate, Built<$AssessmentCreate, $AssessmentCreateBuilder> {
  $AssessmentCreate._();

  factory $AssessmentCreate([void Function($AssessmentCreateBuilder)? updates]) = _$$AssessmentCreate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults($AssessmentCreateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<$AssessmentCreate> get serializer => _$$AssessmentCreateSerializer();
}

class _$$AssessmentCreateSerializer implements PrimitiveSerializer<$AssessmentCreate> {
  @override
  final Iterable<Type> types = const [$AssessmentCreate, _$$AssessmentCreate];

  @override
  final String wireName = r'$AssessmentCreate';

  @override
  Object serialize(
    Serializers serializers,
    $AssessmentCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return serializers.serialize(object, specifiedType: FullType(AssessmentCreate))!;
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AssessmentCreateBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'teachingAssignmentId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.teachingAssignmentId = valueDes;
          break;
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.title = valueDes;
          break;
        case r'instructions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.instructions = valueDes;
          break;
        case r'assessmentType':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(AssessmentCreateAssessmentTypeEnum),
          ) as AssessmentCreateAssessmentTypeEnum?;
          if (valueDes == null) continue;
          result.assessmentType = valueDes;
          break;
        case r'startsAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.startsAt = valueDes;
          break;
        case r'endsAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.endsAt = valueDes;
          break;
        case r'durationMinutes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.durationMinutes = valueDes;
          break;
        case r'totalMarks':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.totalMarks = valueDes;
          break;
        case r'questionIds':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(int)]),
          ) as BuiltList<int>;
          result.questionIds.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  $AssessmentCreate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = $AssessmentCreateBuilder();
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

class AssessmentCreateAssessmentTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'QUIZ')
  static const AssessmentCreateAssessmentTypeEnum QUIZ = _$assessmentCreateAssessmentTypeEnum_QUIZ;
  @BuiltValueEnumConst(wireName: r'UNIT_TEST')
  static const AssessmentCreateAssessmentTypeEnum UNIT_TEST = _$assessmentCreateAssessmentTypeEnum_UNIT_TEST;
  @BuiltValueEnumConst(wireName: r'EXAM')
  static const AssessmentCreateAssessmentTypeEnum EXAM = _$assessmentCreateAssessmentTypeEnum_EXAM;
  @BuiltValueEnumConst(wireName: r'PRACTICE')
  static const AssessmentCreateAssessmentTypeEnum PRACTICE = _$assessmentCreateAssessmentTypeEnum_PRACTICE;

  static Serializer<AssessmentCreateAssessmentTypeEnum> get serializer => _$assessmentCreateAssessmentTypeEnumSerializer;

  const AssessmentCreateAssessmentTypeEnum._(String name): super(name);

  static BuiltSet<AssessmentCreateAssessmentTypeEnum> get values => _$assessmentCreateAssessmentTypeEnumValues;
  static AssessmentCreateAssessmentTypeEnum valueOf(String name) => _$assessmentCreateAssessmentTypeEnumValueOf(name);
}

