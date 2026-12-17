//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:school_api_client/src/model/date.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'enrollment_create.g.dart';

/// EnrollmentCreate
///
/// Properties:
/// * [studentId] - Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
/// * [academicYearId] - Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
/// * [sectionId] - Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
/// * [rollNumber] 
/// * [startsOn] 
@BuiltValue(instantiable: false)
abstract class EnrollmentCreate  {
  /// Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
  @BuiltValueField(wireName: r'studentId')
  int get studentId;

  /// Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
  @BuiltValueField(wireName: r'academicYearId')
  int get academicYearId;

  /// Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
  @BuiltValueField(wireName: r'sectionId')
  int get sectionId;

  @BuiltValueField(wireName: r'rollNumber')
  String? get rollNumber;

  @BuiltValueField(wireName: r'startsOn')
  Date get startsOn;

  @BuiltValueSerializer(custom: true)
  static Serializer<EnrollmentCreate> get serializer => _$EnrollmentCreateSerializer();
}

class _$EnrollmentCreateSerializer implements PrimitiveSerializer<EnrollmentCreate> {
  @override
  final Iterable<Type> types = const [EnrollmentCreate];

  @override
  final String wireName = r'EnrollmentCreate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    EnrollmentCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'studentId';
    yield serializers.serialize(
      object.studentId,
      specifiedType: const FullType(int),
    );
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
    if (object.rollNumber != null) {
      yield r'rollNumber';
      yield serializers.serialize(
        object.rollNumber,
        specifiedType: const FullType(String),
      );
    }
    yield r'startsOn';
    yield serializers.serialize(
      object.startsOn,
      specifiedType: const FullType(Date),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    EnrollmentCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  @override
  EnrollmentCreate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return serializers.deserialize(serialized, specifiedType: FullType($EnrollmentCreate)) as $EnrollmentCreate;
  }
}


/// a concrete implementation of [EnrollmentCreate], since [EnrollmentCreate] is not instantiable
@BuiltValue(instantiable: true)
abstract class $EnrollmentCreate implements EnrollmentCreate, Built<$EnrollmentCreate, $EnrollmentCreateBuilder> {
  $EnrollmentCreate._();

  factory $EnrollmentCreate([void Function($EnrollmentCreateBuilder)? updates]) = _$$EnrollmentCreate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults($EnrollmentCreateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<$EnrollmentCreate> get serializer => _$$EnrollmentCreateSerializer();
}

class _$$EnrollmentCreateSerializer implements PrimitiveSerializer<$EnrollmentCreate> {
  @override
  final Iterable<Type> types = const [$EnrollmentCreate, _$$EnrollmentCreate];

  @override
  final String wireName = r'$EnrollmentCreate';

  @override
  Object serialize(
    Serializers serializers,
    $EnrollmentCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return serializers.serialize(object, specifiedType: FullType(EnrollmentCreate))!;
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required EnrollmentCreateBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'studentId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.studentId = valueDes;
          break;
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
        case r'rollNumber':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.rollNumber = valueDes;
          break;
        case r'startsOn':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Date),
          ) as Date;
          result.startsOn = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  $EnrollmentCreate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = $EnrollmentCreateBuilder();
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

