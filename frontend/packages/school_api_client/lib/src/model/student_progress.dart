//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:school_api_client/src/model/student_progress_subjects_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'student_progress.g.dart';

/// StudentProgress
///
/// Properties:
/// * [studentId] 
/// * [academicYearId] 
/// * [subjects] 
@BuiltValue()
abstract class StudentProgress implements Built<StudentProgress, StudentProgressBuilder> {
  @BuiltValueField(wireName: r'studentId')
  String? get studentId;

  @BuiltValueField(wireName: r'academicYearId')
  String? get academicYearId;

  @BuiltValueField(wireName: r'subjects')
  BuiltList<StudentProgressSubjectsInner>? get subjects;

  StudentProgress._();

  factory StudentProgress([void updates(StudentProgressBuilder b)]) = _$StudentProgress;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(StudentProgressBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<StudentProgress> get serializer => _$StudentProgressSerializer();
}

class _$StudentProgressSerializer implements PrimitiveSerializer<StudentProgress> {
  @override
  final Iterable<Type> types = const [StudentProgress, _$StudentProgress];

  @override
  final String wireName = r'StudentProgress';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    StudentProgress object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.studentId != null) {
      yield r'studentId';
      yield serializers.serialize(
        object.studentId,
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
    if (object.subjects != null) {
      yield r'subjects';
      yield serializers.serialize(
        object.subjects,
        specifiedType: const FullType(BuiltList, [FullType(StudentProgressSubjectsInner)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    StudentProgress object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required StudentProgressBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'studentId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.studentId = valueDes;
          break;
        case r'academicYearId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.academicYearId = valueDes;
          break;
        case r'subjects':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(StudentProgressSubjectsInner)]),
          ) as BuiltList<StudentProgressSubjectsInner>?;
          if (valueDes == null) continue;
          result.subjects.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  StudentProgress deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = StudentProgressBuilder();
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


