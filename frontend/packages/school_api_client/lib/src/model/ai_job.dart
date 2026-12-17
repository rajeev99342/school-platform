//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:school_api_client/src/model/ai_job_candidate_questions_inner.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'ai_job.g.dart';

/// AiJob
///
/// Properties:
/// * [id] - Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
/// * [jobType] 
/// * [status] 
/// * [progressPercent] 
/// * [candidateQuestions] 
@BuiltValue()
abstract class AiJob implements Built<AiJob, AiJobBuilder> {
  /// Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
  @BuiltValueField(wireName: r'id')
  int? get id;

  @BuiltValueField(wireName: r'jobType')
  String? get jobType;

  @BuiltValueField(wireName: r'status')
  AiJobStatusEnum? get status;
  // enum statusEnum {  QUEUED,  RUNNING,  SUCCEEDED,  FAILED,  CANCELLED,  };

  @BuiltValueField(wireName: r'progressPercent')
  int? get progressPercent;

  @BuiltValueField(wireName: r'candidateQuestions')
  BuiltList<AiJobCandidateQuestionsInner>? get candidateQuestions;

  AiJob._();

  factory AiJob([void updates(AiJobBuilder b)]) = _$AiJob;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AiJobBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AiJob> get serializer => _$AiJobSerializer();
}

class _$AiJobSerializer implements PrimitiveSerializer<AiJob> {
  @override
  final Iterable<Type> types = const [AiJob, _$AiJob];

  @override
  final String wireName = r'AiJob';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AiJob object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(int),
      );
    }
    if (object.jobType != null) {
      yield r'jobType';
      yield serializers.serialize(
        object.jobType,
        specifiedType: const FullType(String),
      );
    }
    if (object.status != null) {
      yield r'status';
      yield serializers.serialize(
        object.status,
        specifiedType: const FullType(AiJobStatusEnum),
      );
    }
    if (object.progressPercent != null) {
      yield r'progressPercent';
      yield serializers.serialize(
        object.progressPercent,
        specifiedType: const FullType(int),
      );
    }
    if (object.candidateQuestions != null) {
      yield r'candidateQuestions';
      yield serializers.serialize(
        object.candidateQuestions,
        specifiedType: const FullType(BuiltList, [FullType(AiJobCandidateQuestionsInner)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    AiJob object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AiJobBuilder result,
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
        case r'jobType':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.jobType = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(AiJobStatusEnum),
          ) as AiJobStatusEnum?;
          if (valueDes == null) continue;
          result.status = valueDes;
          break;
        case r'progressPercent':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.progressPercent = valueDes;
          break;
        case r'candidateQuestions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(AiJobCandidateQuestionsInner)]),
          ) as BuiltList<AiJobCandidateQuestionsInner>?;
          if (valueDes == null) continue;
          result.candidateQuestions.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AiJob deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AiJobBuilder();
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


class AiJobStatusEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'QUEUED')
  static const AiJobStatusEnum QUEUED = _$aiJobStatusEnum_QUEUED;
  @BuiltValueEnumConst(wireName: r'RUNNING')
  static const AiJobStatusEnum RUNNING = _$aiJobStatusEnum_RUNNING;
  @BuiltValueEnumConst(wireName: r'SUCCEEDED')
  static const AiJobStatusEnum SUCCEEDED = _$aiJobStatusEnum_SUCCEEDED;
  @BuiltValueEnumConst(wireName: r'FAILED')
  static const AiJobStatusEnum FAILED = _$aiJobStatusEnum_FAILED;
  @BuiltValueEnumConst(wireName: r'CANCELLED')
  static const AiJobStatusEnum CANCELLED = _$aiJobStatusEnum_CANCELLED;

  static Serializer<AiJobStatusEnum> get serializer => _$aiJobStatusEnumSerializer;

  const AiJobStatusEnum._(String name): super(name);

  static BuiltSet<AiJobStatusEnum> get values => _$aiJobStatusEnumValues;
  static AiJobStatusEnum valueOf(String name) => _$aiJobStatusEnumValueOf(name);
}

