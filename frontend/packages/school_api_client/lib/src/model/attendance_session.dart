//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:school_api_client/src/model/date.dart';
import 'package:built_collection/built_collection.dart';
import 'package:school_api_client/src/model/attendance_session_create.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'attendance_session.g.dart';

/// AttendanceSession
///
/// Properties:
/// * [academicYearId] - Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
/// * [sectionId] - Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
/// * [teachingAssignmentId] - Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
/// * [attendanceDate] 
/// * [periodLabel] 
/// * [id] - Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
/// * [status] 
/// * [totalStudents] 
/// * [presentCount] 
/// * [absentCount] 
/// * [finalizedAt] 
@BuiltValue()
abstract class AttendanceSession implements AttendanceSessionCreate, Built<AttendanceSession, AttendanceSessionBuilder> {
  @BuiltValueField(wireName: r'finalizedAt')
  DateTime? get finalizedAt;

  @BuiltValueField(wireName: r'presentCount')
  int? get presentCount;

  @BuiltValueField(wireName: r'totalStudents')
  int get totalStudents;

  /// Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
  @BuiltValueField(wireName: r'id')
  int get id;

  @BuiltValueField(wireName: r'absentCount')
  int? get absentCount;

  @BuiltValueField(wireName: r'status')
  AttendanceSessionStatusEnum get status;
  // enum statusEnum {  DRAFT,  FINALIZED,  REOPENED,  };

  AttendanceSession._();

  factory AttendanceSession([void updates(AttendanceSessionBuilder b)]) = _$AttendanceSession;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AttendanceSessionBuilder b) => b
      ..periodLabel = 'DAILY';

  @BuiltValueSerializer(custom: true)
  static Serializer<AttendanceSession> get serializer => _$AttendanceSessionSerializer();
}

class _$AttendanceSessionSerializer implements PrimitiveSerializer<AttendanceSession> {
  @override
  final Iterable<Type> types = const [AttendanceSession, _$AttendanceSession];

  @override
  final String wireName = r'AttendanceSession';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AttendanceSession object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'periodLabel';
    yield serializers.serialize(
      object.periodLabel,
      specifiedType: const FullType(String),
    );
    if (object.finalizedAt != null) {
      yield r'finalizedAt';
      yield serializers.serialize(
        object.finalizedAt,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.presentCount != null) {
      yield r'presentCount';
      yield serializers.serialize(
        object.presentCount,
        specifiedType: const FullType(int),
      );
    }
    yield r'academicYearId';
    yield serializers.serialize(
      object.academicYearId,
      specifiedType: const FullType(int),
    );
    yield r'totalStudents';
    yield serializers.serialize(
      object.totalStudents,
      specifiedType: const FullType(int),
    );
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(int),
    );
    if (object.absentCount != null) {
      yield r'absentCount';
      yield serializers.serialize(
        object.absentCount,
        specifiedType: const FullType(int),
      );
    }
    yield r'sectionId';
    yield serializers.serialize(
      object.sectionId,
      specifiedType: const FullType(int),
    );
    yield r'attendanceDate';
    yield serializers.serialize(
      object.attendanceDate,
      specifiedType: const FullType(Date),
    );
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(AttendanceSessionStatusEnum),
    );
    if (object.teachingAssignmentId != null) {
      yield r'teachingAssignmentId';
      yield serializers.serialize(
        object.teachingAssignmentId,
        specifiedType: const FullType.nullable(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    AttendanceSession object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AttendanceSessionBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'periodLabel':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.periodLabel = valueDes;
          break;
        case r'finalizedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.finalizedAt = valueDes;
          break;
        case r'presentCount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.presentCount = valueDes;
          break;
        case r'academicYearId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.academicYearId = valueDes;
          break;
        case r'totalStudents':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.totalStudents = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.id = valueDes;
          break;
        case r'absentCount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.absentCount = valueDes;
          break;
        case r'sectionId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.sectionId = valueDes;
          break;
        case r'attendanceDate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Date),
          ) as Date;
          result.attendanceDate = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(AttendanceSessionStatusEnum),
          ) as AttendanceSessionStatusEnum;
          result.status = valueDes;
          break;
        case r'teachingAssignmentId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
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
  AttendanceSession deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AttendanceSessionBuilder();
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


class AttendanceSessionStatusEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'DRAFT')
  static const AttendanceSessionStatusEnum DRAFT = _$attendanceSessionStatusEnum_DRAFT;
  @BuiltValueEnumConst(wireName: r'FINALIZED')
  static const AttendanceSessionStatusEnum FINALIZED = _$attendanceSessionStatusEnum_FINALIZED;
  @BuiltValueEnumConst(wireName: r'REOPENED')
  static const AttendanceSessionStatusEnum REOPENED = _$attendanceSessionStatusEnum_REOPENED;

  static Serializer<AttendanceSessionStatusEnum> get serializer => _$attendanceSessionStatusEnumSerializer;

  const AttendanceSessionStatusEnum._(String name): super(name);

  static BuiltSet<AttendanceSessionStatusEnum> get values => _$attendanceSessionStatusEnumValues;
  static AttendanceSessionStatusEnum valueOf(String name) => _$attendanceSessionStatusEnumValueOf(name);
}

