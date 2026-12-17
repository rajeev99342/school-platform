//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:school_api_client/src/model/date.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'attendance_session_create.g.dart';

/// AttendanceSessionCreate
///
/// Properties:
/// * [academicYearId] - Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
/// * [sectionId] - Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
/// * [teachingAssignmentId] - Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
/// * [attendanceDate] 
/// * [periodLabel] 
@BuiltValue(instantiable: false)
abstract class AttendanceSessionCreate  {
  /// Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
  @BuiltValueField(wireName: r'academicYearId')
  int get academicYearId;

  /// Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
  @BuiltValueField(wireName: r'sectionId')
  int get sectionId;

  /// Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
  @BuiltValueField(wireName: r'teachingAssignmentId')
  int? get teachingAssignmentId;

  @BuiltValueField(wireName: r'attendanceDate')
  Date get attendanceDate;

  @BuiltValueField(wireName: r'periodLabel')
  String get periodLabel;

  @BuiltValueSerializer(custom: true)
  static Serializer<AttendanceSessionCreate> get serializer => _$AttendanceSessionCreateSerializer();
}

class _$AttendanceSessionCreateSerializer implements PrimitiveSerializer<AttendanceSessionCreate> {
  @override
  final Iterable<Type> types = const [AttendanceSessionCreate];

  @override
  final String wireName = r'AttendanceSessionCreate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AttendanceSessionCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'academicYearId';
    yield serializers.serialize(
      object.academicYearId,
      specifiedType: const FullType(int),
    );
    yield r'sectionId';
    yield serializers.serialize(
      object.sectionId,
      specifiedType: const FullType(int),
    );
    if (object.teachingAssignmentId != null) {
      yield r'teachingAssignmentId';
      yield serializers.serialize(
        object.teachingAssignmentId,
        specifiedType: const FullType.nullable(int),
      );
    }
    yield r'attendanceDate';
    yield serializers.serialize(
      object.attendanceDate,
      specifiedType: const FullType(Date),
    );
    yield r'periodLabel';
    yield serializers.serialize(
      object.periodLabel,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AttendanceSessionCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  @override
  AttendanceSessionCreate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return serializers.deserialize(serialized, specifiedType: FullType($AttendanceSessionCreate)) as $AttendanceSessionCreate;
  }
}


/// a concrete implementation of [AttendanceSessionCreate], since [AttendanceSessionCreate] is not instantiable
@BuiltValue(instantiable: true)
abstract class $AttendanceSessionCreate implements AttendanceSessionCreate, Built<$AttendanceSessionCreate, $AttendanceSessionCreateBuilder> {
  $AttendanceSessionCreate._();

  factory $AttendanceSessionCreate([void Function($AttendanceSessionCreateBuilder)? updates]) = _$$AttendanceSessionCreate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults($AttendanceSessionCreateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<$AttendanceSessionCreate> get serializer => _$$AttendanceSessionCreateSerializer();
}

class _$$AttendanceSessionCreateSerializer implements PrimitiveSerializer<$AttendanceSessionCreate> {
  @override
  final Iterable<Type> types = const [$AttendanceSessionCreate, _$$AttendanceSessionCreate];

  @override
  final String wireName = r'$AttendanceSessionCreate';

  @override
  Object serialize(
    Serializers serializers,
    $AttendanceSessionCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return serializers.serialize(object, specifiedType: FullType(AttendanceSessionCreate))!;
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AttendanceSessionCreateBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'academicYearId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.academicYearId = valueDes;
          break;
        case r'sectionId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.sectionId = valueDes;
          break;
        case r'teachingAssignmentId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.teachingAssignmentId = valueDes;
          break;
        case r'attendanceDate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Date),
          ) as Date;
          result.attendanceDate = valueDes;
          break;
        case r'periodLabel':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.periodLabel = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  $AttendanceSessionCreate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = $AttendanceSessionCreateBuilder();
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

