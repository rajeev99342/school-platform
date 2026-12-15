//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'teaching_assignment_create.g.dart';

/// TeachingAssignmentCreate
///
/// Properties:
/// * [academicYearId] 
/// * [sectionId] 
/// * [subjectId] 
/// * [staffId] 
/// * [isClassTeacher] 
@BuiltValue()
abstract class TeachingAssignmentCreate implements Built<TeachingAssignmentCreate, TeachingAssignmentCreateBuilder> {
  @BuiltValueField(wireName: r'academicYearId')
  String get academicYearId;

  @BuiltValueField(wireName: r'sectionId')
  String get sectionId;

  @BuiltValueField(wireName: r'subjectId')
  String get subjectId;

  @BuiltValueField(wireName: r'staffId')
  String get staffId;

  @BuiltValueField(wireName: r'isClassTeacher')
  bool? get isClassTeacher;

  TeachingAssignmentCreate._();

  factory TeachingAssignmentCreate([void updates(TeachingAssignmentCreateBuilder b)]) = _$TeachingAssignmentCreate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TeachingAssignmentCreateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TeachingAssignmentCreate> get serializer => _$TeachingAssignmentCreateSerializer();
}

class _$TeachingAssignmentCreateSerializer implements PrimitiveSerializer<TeachingAssignmentCreate> {
  @override
  final Iterable<Type> types = const [TeachingAssignmentCreate, _$TeachingAssignmentCreate];

  @override
  final String wireName = r'TeachingAssignmentCreate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TeachingAssignmentCreate object, {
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
    yield r'subjectId';
    yield serializers.serialize(
      object.subjectId,
      specifiedType: const FullType(String),
    );
    yield r'staffId';
    yield serializers.serialize(
      object.staffId,
      specifiedType: const FullType(String),
    );
    if (object.isClassTeacher != null) {
      yield r'isClassTeacher';
      yield serializers.serialize(
        object.isClassTeacher,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    TeachingAssignmentCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TeachingAssignmentCreateBuilder result,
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
        case r'subjectId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.subjectId = valueDes;
          break;
        case r'staffId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.staffId = valueDes;
          break;
        case r'isClassTeacher':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isClassTeacher = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TeachingAssignmentCreate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TeachingAssignmentCreateBuilder();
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


