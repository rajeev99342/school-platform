//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:school_api_client/src/model/assessment_create.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'assessment.g.dart';

/// Assessment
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
/// * [id] - Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
/// * [status] 
/// * [publishedAt] 
@BuiltValue()
abstract class Assessment implements AssessmentCreate, Built<Assessment, AssessmentBuilder> {
  @BuiltValueField(wireName: r'publishedAt')
  DateTime? get publishedAt;

  /// Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
  @BuiltValueField(wireName: r'id')
  int? get id;

  @BuiltValueField(wireName: r'status')
  String? get status;

  Assessment._();

  factory Assessment([void updates(AssessmentBuilder b)]) = _$Assessment;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AssessmentBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<Assessment> get serializer => _$AssessmentSerializer();
}

class _$AssessmentSerializer implements PrimitiveSerializer<Assessment> {
  @override
  final Iterable<Type> types = const [Assessment, _$Assessment];

  @override
  final String wireName = r'Assessment';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Assessment object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.instructions != null) {
      yield r'instructions';
      yield serializers.serialize(
        object.instructions,
        specifiedType: const FullType(String),
      );
    }
    if (object.durationMinutes != null) {
      yield r'durationMinutes';
      yield serializers.serialize(
        object.durationMinutes,
        specifiedType: const FullType(int),
      );
    }
    if (object.assessmentType != null) {
      yield r'assessmentType';
      yield serializers.serialize(
        object.assessmentType,
        specifiedType: const FullType(AssessmentCreateAssessmentTypeEnum),
      );
    }
    if (object.publishedAt != null) {
      yield r'publishedAt';
      yield serializers.serialize(
        object.publishedAt,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.startsAt != null) {
      yield r'startsAt';
      yield serializers.serialize(
        object.startsAt,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(int),
      );
    }
    yield r'questionIds';
    yield serializers.serialize(
      object.questionIds,
      specifiedType: const FullType(BuiltList, [FullType(int)]),
    );
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    yield r'totalMarks';
    yield serializers.serialize(
      object.totalMarks,
      specifiedType: const FullType(num),
    );
    if (object.endsAt != null) {
      yield r'endsAt';
      yield serializers.serialize(
        object.endsAt,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.status != null) {
      yield r'status';
      yield serializers.serialize(
        object.status,
        specifiedType: const FullType(String),
      );
    }
    yield r'teachingAssignmentId';
    yield serializers.serialize(
      object.teachingAssignmentId,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    Assessment object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AssessmentBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'instructions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.instructions = valueDes;
          break;
        case r'durationMinutes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.durationMinutes = valueDes;
          break;
        case r'assessmentType':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(AssessmentCreateAssessmentTypeEnum),
          ) as AssessmentCreateAssessmentTypeEnum?;
          if (valueDes == null) continue;
          result.assessmentType = valueDes;
          break;
        case r'publishedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.publishedAt = valueDes;
          break;
        case r'startsAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.startsAt = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.id = valueDes;
          break;
        case r'questionIds':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(int)]),
          ) as BuiltList<int>;
          result.questionIds.replace(valueDes);
          break;
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.title = valueDes;
          break;
        case r'totalMarks':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.totalMarks = valueDes;
          break;
        case r'endsAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.endsAt = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.status = valueDes;
          break;
        case r'teachingAssignmentId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.teachingAssignmentId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  Assessment deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AssessmentBuilder();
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


class AssessmentAssessmentTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'QUIZ')
  static const AssessmentAssessmentTypeEnum QUIZ = _$assessmentAssessmentTypeEnum_QUIZ;
  @BuiltValueEnumConst(wireName: r'UNIT_TEST')
  static const AssessmentAssessmentTypeEnum UNIT_TEST = _$assessmentAssessmentTypeEnum_UNIT_TEST;
  @BuiltValueEnumConst(wireName: r'EXAM')
  static const AssessmentAssessmentTypeEnum EXAM = _$assessmentAssessmentTypeEnum_EXAM;
  @BuiltValueEnumConst(wireName: r'PRACTICE')
  static const AssessmentAssessmentTypeEnum PRACTICE = _$assessmentAssessmentTypeEnum_PRACTICE;

  static Serializer<AssessmentAssessmentTypeEnum> get serializer => _$assessmentAssessmentTypeEnumSerializer;

  const AssessmentAssessmentTypeEnum._(String name): super(name);

  static BuiltSet<AssessmentAssessmentTypeEnum> get values => _$assessmentAssessmentTypeEnumValues;
  static AssessmentAssessmentTypeEnum valueOf(String name) => _$assessmentAssessmentTypeEnumValueOf(name);
}

