//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:school_api_client/src/model/student_progress_subjects_inner_topics_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'student_progress_subjects_inner.g.dart';

/// StudentProgressSubjectsInner
///
/// Properties:
/// * [subjectId] - Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
/// * [subjectName] 
/// * [averageScorePercent] 
/// * [topics] 
@BuiltValue()
abstract class StudentProgressSubjectsInner implements Built<StudentProgressSubjectsInner, StudentProgressSubjectsInnerBuilder> {
  /// Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
  @BuiltValueField(wireName: r'subjectId')
  int? get subjectId;

  @BuiltValueField(wireName: r'subjectName')
  String? get subjectName;

  @BuiltValueField(wireName: r'averageScorePercent')
  num? get averageScorePercent;

  @BuiltValueField(wireName: r'topics')
  BuiltList<StudentProgressSubjectsInnerTopicsInner>? get topics;

  StudentProgressSubjectsInner._();

  factory StudentProgressSubjectsInner([void updates(StudentProgressSubjectsInnerBuilder b)]) = _$StudentProgressSubjectsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(StudentProgressSubjectsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<StudentProgressSubjectsInner> get serializer => _$StudentProgressSubjectsInnerSerializer();
}

class _$StudentProgressSubjectsInnerSerializer implements PrimitiveSerializer<StudentProgressSubjectsInner> {
  @override
  final Iterable<Type> types = const [StudentProgressSubjectsInner, _$StudentProgressSubjectsInner];

  @override
  final String wireName = r'StudentProgressSubjectsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    StudentProgressSubjectsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.subjectId != null) {
      yield r'subjectId';
      yield serializers.serialize(
        object.subjectId,
        specifiedType: const FullType(int),
      );
    }
    if (object.subjectName != null) {
      yield r'subjectName';
      yield serializers.serialize(
        object.subjectName,
        specifiedType: const FullType(String),
      );
    }
    if (object.averageScorePercent != null) {
      yield r'averageScorePercent';
      yield serializers.serialize(
        object.averageScorePercent,
        specifiedType: const FullType(num),
      );
    }
    if (object.topics != null) {
      yield r'topics';
      yield serializers.serialize(
        object.topics,
        specifiedType: const FullType(BuiltList, [FullType(StudentProgressSubjectsInnerTopicsInner)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    StudentProgressSubjectsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required StudentProgressSubjectsInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'subjectId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.subjectId = valueDes;
          break;
        case r'subjectName':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.subjectName = valueDes;
          break;
        case r'averageScorePercent':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.averageScorePercent = valueDes;
          break;
        case r'topics':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(StudentProgressSubjectsInnerTopicsInner)]),
          ) as BuiltList<StudentProgressSubjectsInnerTopicsInner>?;
          if (valueDes == null) continue;
          result.topics.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  StudentProgressSubjectsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = StudentProgressSubjectsInnerBuilder();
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


