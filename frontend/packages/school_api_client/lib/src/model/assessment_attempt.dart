//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'assessment_attempt.g.dart';

/// AssessmentAttempt
///
/// Properties:
/// * [id] - Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
/// * [assessmentId] - Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
/// * [status] 
/// * [startedAt] 
/// * [submittedAt] 
/// * [score] 
@BuiltValue()
abstract class AssessmentAttempt implements Built<AssessmentAttempt, AssessmentAttemptBuilder> {
  /// Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
  @BuiltValueField(wireName: r'id')
  int? get id;

  /// Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
  @BuiltValueField(wireName: r'assessmentId')
  int? get assessmentId;

  @BuiltValueField(wireName: r'status')
  AssessmentAttemptStatusEnum? get status;
  // enum statusEnum {  IN_PROGRESS,  SUBMITTED,  AUTO_SUBMITTED,  REVIEWED,  };

  @BuiltValueField(wireName: r'startedAt')
  DateTime? get startedAt;

  @BuiltValueField(wireName: r'submittedAt')
  DateTime? get submittedAt;

  @BuiltValueField(wireName: r'score')
  num? get score;

  AssessmentAttempt._();

  factory AssessmentAttempt([void updates(AssessmentAttemptBuilder b)]) = _$AssessmentAttempt;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AssessmentAttemptBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AssessmentAttempt> get serializer => _$AssessmentAttemptSerializer();
}

class _$AssessmentAttemptSerializer implements PrimitiveSerializer<AssessmentAttempt> {
  @override
  final Iterable<Type> types = const [AssessmentAttempt, _$AssessmentAttempt];

  @override
  final String wireName = r'AssessmentAttempt';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AssessmentAttempt object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(int),
      );
    }
    if (object.assessmentId != null) {
      yield r'assessmentId';
      yield serializers.serialize(
        object.assessmentId,
        specifiedType: const FullType(int),
      );
    }
    if (object.status != null) {
      yield r'status';
      yield serializers.serialize(
        object.status,
        specifiedType: const FullType(AssessmentAttemptStatusEnum),
      );
    }
    if (object.startedAt != null) {
      yield r'startedAt';
      yield serializers.serialize(
        object.startedAt,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.submittedAt != null) {
      yield r'submittedAt';
      yield serializers.serialize(
        object.submittedAt,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.score != null) {
      yield r'score';
      yield serializers.serialize(
        object.score,
        specifiedType: const FullType(num),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    AssessmentAttempt object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AssessmentAttemptBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.id = valueDes;
          break;
        case r'assessmentId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.assessmentId = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(AssessmentAttemptStatusEnum),
          ) as AssessmentAttemptStatusEnum?;
          if (valueDes == null) continue;
          result.status = valueDes;
          break;
        case r'startedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.startedAt = valueDes;
          break;
        case r'submittedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.submittedAt = valueDes;
          break;
        case r'score':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.score = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AssessmentAttempt deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AssessmentAttemptBuilder();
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


class AssessmentAttemptStatusEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'IN_PROGRESS')
  static const AssessmentAttemptStatusEnum IN_PROGRESS = _$assessmentAttemptStatusEnum_IN_PROGRESS;
  @BuiltValueEnumConst(wireName: r'SUBMITTED')
  static const AssessmentAttemptStatusEnum SUBMITTED = _$assessmentAttemptStatusEnum_SUBMITTED;
  @BuiltValueEnumConst(wireName: r'AUTO_SUBMITTED')
  static const AssessmentAttemptStatusEnum AUTO_SUBMITTED = _$assessmentAttemptStatusEnum_AUTO_SUBMITTED;
  @BuiltValueEnumConst(wireName: r'REVIEWED')
  static const AssessmentAttemptStatusEnum REVIEWED = _$assessmentAttemptStatusEnum_REVIEWED;

  static Serializer<AssessmentAttemptStatusEnum> get serializer => _$assessmentAttemptStatusEnumSerializer;

  const AssessmentAttemptStatusEnum._(String name): super(name);

  static BuiltSet<AssessmentAttemptStatusEnum> get values => _$assessmentAttemptStatusEnumValues;
  static AssessmentAttemptStatusEnum valueOf(String name) => _$assessmentAttemptStatusEnumValueOf(name);
}

