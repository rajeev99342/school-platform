//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:school_api_client/src/model/date.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'student_create.g.dart';

/// StudentCreate
///
/// Properties:
/// * [campusId] 
/// * [admissionNumber] 
/// * [firstName] 
/// * [middleName] 
/// * [lastName] 
/// * [dateOfBirth] 
/// * [gender] 
/// * [admissionDate] 
/// * [sectionId] 
/// * [academicYearId] 
/// * [guardianIds] 
@BuiltValue(instantiable: false)
abstract class StudentCreate  {
  @BuiltValueField(wireName: r'campusId')
  String get campusId;

  @BuiltValueField(wireName: r'admissionNumber')
  String get admissionNumber;

  @BuiltValueField(wireName: r'firstName')
  String get firstName;

  @BuiltValueField(wireName: r'middleName')
  String? get middleName;

  @BuiltValueField(wireName: r'lastName')
  String? get lastName;

  @BuiltValueField(wireName: r'dateOfBirth')
  Date? get dateOfBirth;

  @BuiltValueField(wireName: r'gender')
  String? get gender;

  @BuiltValueField(wireName: r'admissionDate')
  Date get admissionDate;

  @BuiltValueField(wireName: r'sectionId')
  String? get sectionId;

  @BuiltValueField(wireName: r'academicYearId')
  String? get academicYearId;

  @BuiltValueField(wireName: r'guardianIds')
  BuiltList<String>? get guardianIds;

  @BuiltValueSerializer(custom: true)
  static Serializer<StudentCreate> get serializer => _$StudentCreateSerializer();
}

class _$StudentCreateSerializer implements PrimitiveSerializer<StudentCreate> {
  @override
  final Iterable<Type> types = const [StudentCreate];

  @override
  final String wireName = r'StudentCreate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    StudentCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'campusId';
    yield serializers.serialize(
      object.campusId,
      specifiedType: const FullType(String),
    );
    yield r'admissionNumber';
    yield serializers.serialize(
      object.admissionNumber,
      specifiedType: const FullType(String),
    );
    yield r'firstName';
    yield serializers.serialize(
      object.firstName,
      specifiedType: const FullType(String),
    );
    if (object.middleName != null) {
      yield r'middleName';
      yield serializers.serialize(
        object.middleName,
        specifiedType: const FullType(String),
      );
    }
    if (object.lastName != null) {
      yield r'lastName';
      yield serializers.serialize(
        object.lastName,
        specifiedType: const FullType(String),
      );
    }
    if (object.dateOfBirth != null) {
      yield r'dateOfBirth';
      yield serializers.serialize(
        object.dateOfBirth,
        specifiedType: const FullType(Date),
      );
    }
    if (object.gender != null) {
      yield r'gender';
      yield serializers.serialize(
        object.gender,
        specifiedType: const FullType(String),
      );
    }
    yield r'admissionDate';
    yield serializers.serialize(
      object.admissionDate,
      specifiedType: const FullType(Date),
    );
    if (object.sectionId != null) {
      yield r'sectionId';
      yield serializers.serialize(
        object.sectionId,
        specifiedType: const FullType(String),
      );
    }
    if (object.academicYearId != null) {
      yield r'academicYearId';
      yield serializers.serialize(
        object.academicYearId,
        specifiedType: const FullType(String),
      );
    }
    if (object.guardianIds != null) {
      yield r'guardianIds';
      yield serializers.serialize(
        object.guardianIds,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    StudentCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  @override
  StudentCreate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return serializers.deserialize(serialized, specifiedType: FullType($StudentCreate)) as $StudentCreate;
  }
}


/// a concrete implementation of [StudentCreate], since [StudentCreate] is not instantiable
@BuiltValue(instantiable: true)
abstract class $StudentCreate implements StudentCreate, Built<$StudentCreate, $StudentCreateBuilder> {
  $StudentCreate._();

  factory $StudentCreate([void Function($StudentCreateBuilder)? updates]) = _$$StudentCreate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults($StudentCreateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<$StudentCreate> get serializer => _$$StudentCreateSerializer();
}

class _$$StudentCreateSerializer implements PrimitiveSerializer<$StudentCreate> {
  @override
  final Iterable<Type> types = const [$StudentCreate, _$$StudentCreate];

  @override
  final String wireName = r'$StudentCreate';

  @override
  Object serialize(
    Serializers serializers,
    $StudentCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return serializers.serialize(object, specifiedType: FullType(StudentCreate))!;
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required StudentCreateBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'campusId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.campusId = valueDes;
          break;
        case r'admissionNumber':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.admissionNumber = valueDes;
          break;
        case r'firstName':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.firstName = valueDes;
          break;
        case r'middleName':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.middleName = valueDes;
          break;
        case r'lastName':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.lastName = valueDes;
          break;
        case r'dateOfBirth':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(Date),
          ) as Date?;
          if (valueDes == null) continue;
          result.dateOfBirth = valueDes;
          break;
        case r'gender':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.gender = valueDes;
          break;
        case r'admissionDate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Date),
          ) as Date;
          result.admissionDate = valueDes;
          break;
        case r'sectionId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.sectionId = valueDes;
          break;
        case r'academicYearId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.academicYearId = valueDes;
          break;
        case r'guardianIds':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.guardianIds.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  $StudentCreate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = $StudentCreateBuilder();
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

