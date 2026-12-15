//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:school_api_client/src/model/date.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'student_patch.g.dart';

/// StudentPatch
///
/// Properties:
/// * [firstName] 
/// * [middleName] 
/// * [lastName] 
/// * [dateOfBirth] 
/// * [status] 
@BuiltValue()
abstract class StudentPatch implements Built<StudentPatch, StudentPatchBuilder> {
  @BuiltValueField(wireName: r'firstName')
  String? get firstName;

  @BuiltValueField(wireName: r'middleName')
  String? get middleName;

  @BuiltValueField(wireName: r'lastName')
  String? get lastName;

  @BuiltValueField(wireName: r'dateOfBirth')
  Date? get dateOfBirth;

  @BuiltValueField(wireName: r'status')
  StudentPatchStatusEnum? get status;
  // enum statusEnum {  ACTIVE,  INACTIVE,  TRANSFERRED,  ALUMNI,  };

  StudentPatch._();

  factory StudentPatch([void updates(StudentPatchBuilder b)]) = _$StudentPatch;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(StudentPatchBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<StudentPatch> get serializer => _$StudentPatchSerializer();
}

class _$StudentPatchSerializer implements PrimitiveSerializer<StudentPatch> {
  @override
  final Iterable<Type> types = const [StudentPatch, _$StudentPatch];

  @override
  final String wireName = r'StudentPatch';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    StudentPatch object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.firstName != null) {
      yield r'firstName';
      yield serializers.serialize(
        object.firstName,
        specifiedType: const FullType(String),
      );
    }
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
        specifiedType: const FullType.nullable(Date),
      );
    }
    if (object.status != null) {
      yield r'status';
      yield serializers.serialize(
        object.status,
        specifiedType: const FullType(StudentPatchStatusEnum),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    StudentPatch object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required StudentPatchBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'firstName':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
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
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(StudentPatchStatusEnum),
          ) as StudentPatchStatusEnum?;
          if (valueDes == null) continue;
          result.status = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  StudentPatch deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = StudentPatchBuilder();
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


class StudentPatchStatusEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'ACTIVE')
  static const StudentPatchStatusEnum ACTIVE = _$studentPatchStatusEnum_ACTIVE;
  @BuiltValueEnumConst(wireName: r'INACTIVE')
  static const StudentPatchStatusEnum INACTIVE = _$studentPatchStatusEnum_INACTIVE;
  @BuiltValueEnumConst(wireName: r'TRANSFERRED')
  static const StudentPatchStatusEnum TRANSFERRED = _$studentPatchStatusEnum_TRANSFERRED;
  @BuiltValueEnumConst(wireName: r'ALUMNI')
  static const StudentPatchStatusEnum ALUMNI = _$studentPatchStatusEnum_ALUMNI;

  static Serializer<StudentPatchStatusEnum> get serializer => _$studentPatchStatusEnumSerializer;

  const StudentPatchStatusEnum._(String name): super(name);

  static BuiltSet<StudentPatchStatusEnum> get values => _$studentPatchStatusEnumValues;
  static StudentPatchStatusEnum valueOf(String name) => _$studentPatchStatusEnumValueOf(name);
}

