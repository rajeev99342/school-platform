//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'assignment_submission.g.dart';

/// AssignmentSubmission
///
/// Properties:
/// * [id] - Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
/// * [assignmentId] - Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
/// * [studentId] - Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
/// * [status] 
/// * [submittedAt] 
/// * [marksAwarded] 
/// * [teacherFeedback] 
@BuiltValue()
abstract class AssignmentSubmission implements Built<AssignmentSubmission, AssignmentSubmissionBuilder> {
  /// Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
  @BuiltValueField(wireName: r'id')
  int? get id;

  /// Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
  @BuiltValueField(wireName: r'assignmentId')
  int? get assignmentId;

  /// Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
  @BuiltValueField(wireName: r'studentId')
  int? get studentId;

  @BuiltValueField(wireName: r'status')
  String? get status;

  @BuiltValueField(wireName: r'submittedAt')
  DateTime? get submittedAt;

  @BuiltValueField(wireName: r'marksAwarded')
  num? get marksAwarded;

  @BuiltValueField(wireName: r'teacherFeedback')
  String? get teacherFeedback;

  AssignmentSubmission._();

  factory AssignmentSubmission([void updates(AssignmentSubmissionBuilder b)]) = _$AssignmentSubmission;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AssignmentSubmissionBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AssignmentSubmission> get serializer => _$AssignmentSubmissionSerializer();
}

class _$AssignmentSubmissionSerializer implements PrimitiveSerializer<AssignmentSubmission> {
  @override
  final Iterable<Type> types = const [AssignmentSubmission, _$AssignmentSubmission];

  @override
  final String wireName = r'AssignmentSubmission';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AssignmentSubmission object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(int),
      );
    }
    if (object.assignmentId != null) {
      yield r'assignmentId';
      yield serializers.serialize(
        object.assignmentId,
        specifiedType: const FullType(int),
      );
    }
    if (object.studentId != null) {
      yield r'studentId';
      yield serializers.serialize(
        object.studentId,
        specifiedType: const FullType(int),
      );
    }
    if (object.status != null) {
      yield r'status';
      yield serializers.serialize(
        object.status,
        specifiedType: const FullType(String),
      );
    }
    if (object.submittedAt != null) {
      yield r'submittedAt';
      yield serializers.serialize(
        object.submittedAt,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.marksAwarded != null) {
      yield r'marksAwarded';
      yield serializers.serialize(
        object.marksAwarded,
        specifiedType: const FullType(num),
      );
    }
    if (object.teacherFeedback != null) {
      yield r'teacherFeedback';
      yield serializers.serialize(
        object.teacherFeedback,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    AssignmentSubmission object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AssignmentSubmissionBuilder result,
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
        case r'assignmentId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.assignmentId = valueDes;
          break;
        case r'studentId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.studentId = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.status = valueDes;
          break;
        case r'submittedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.submittedAt = valueDes;
          break;
        case r'marksAwarded':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.marksAwarded = valueDes;
          break;
        case r'teacherFeedback':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.teacherFeedback = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AssignmentSubmission deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AssignmentSubmissionBuilder();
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


