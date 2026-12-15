//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'assignment_submission_create.g.dart';

/// AssignmentSubmissionCreate
///
/// Properties:
/// * [textResponse] 
/// * [fileIds] 
@BuiltValue()
abstract class AssignmentSubmissionCreate implements Built<AssignmentSubmissionCreate, AssignmentSubmissionCreateBuilder> {
  @BuiltValueField(wireName: r'textResponse')
  String? get textResponse;

  @BuiltValueField(wireName: r'fileIds')
  BuiltList<String>? get fileIds;

  AssignmentSubmissionCreate._();

  factory AssignmentSubmissionCreate([void updates(AssignmentSubmissionCreateBuilder b)]) = _$AssignmentSubmissionCreate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AssignmentSubmissionCreateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AssignmentSubmissionCreate> get serializer => _$AssignmentSubmissionCreateSerializer();
}

class _$AssignmentSubmissionCreateSerializer implements PrimitiveSerializer<AssignmentSubmissionCreate> {
  @override
  final Iterable<Type> types = const [AssignmentSubmissionCreate, _$AssignmentSubmissionCreate];

  @override
  final String wireName = r'AssignmentSubmissionCreate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AssignmentSubmissionCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.textResponse != null) {
      yield r'textResponse';
      yield serializers.serialize(
        object.textResponse,
        specifiedType: const FullType(String),
      );
    }
    if (object.fileIds != null) {
      yield r'fileIds';
      yield serializers.serialize(
        object.fileIds,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    AssignmentSubmissionCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AssignmentSubmissionCreateBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'textResponse':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.textResponse = valueDes;
          break;
        case r'fileIds':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.fileIds.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AssignmentSubmissionCreate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AssignmentSubmissionCreateBuilder();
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


