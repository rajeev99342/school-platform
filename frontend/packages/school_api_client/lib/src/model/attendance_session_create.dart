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
/// * [academicYearId] 
/// * [sectionId] 
/// * [teachingAssignmentId] 
/// * [attendanceDate] 
/// * [periodLabel] 
@BuiltValue(instantiable: false)
abstract class AttendanceSessionCreate  {
  @BuiltValueField(wireName: r'academicYearId')
  String get academicYearId;

  @BuiltValueField(wireName: r'sectionId')
  String get sectionId;

  @BuiltValueField(wireName: r'teachingAssignmentId')
  String? get teachingAssignmentId;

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
      specifiedType: const FullType(String),
    );
    yield r'sectionId';
    yield serializers.serialize(
      object.sectionId,
      specifiedType: const FullType(String),
    );
    if (object.teachingAssignmentId != null) {
      yield r'teachingAssignmentId';
      yield serializers.serialize(
        object.teachingAssignmentId,
        specifiedType: const FullType.nullable(String),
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
            specifiedType: const FullType(String),
          ) as String;
          result.academicYearId = valueDes;
          break;
        case r'sectionId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sectionId = valueDes;
          break;
        case r'teachingAssignmentId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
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

