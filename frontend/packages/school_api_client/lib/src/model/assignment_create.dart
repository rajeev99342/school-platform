//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'assignment_create.g.dart';

/// AssignmentCreate
///
/// Properties:
/// * [teachingAssignmentId] - Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
/// * [title] 
/// * [instructions] 
/// * [assignedAt] 
/// * [dueAt] 
/// * [maxMarks] 
/// * [attachmentFileIds] 
@BuiltValue(instantiable: false)
abstract class AssignmentCreate  {
  /// Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
  @BuiltValueField(wireName: r'teachingAssignmentId')
  int get teachingAssignmentId;

  @BuiltValueField(wireName: r'title')
  String get title;

  @BuiltValueField(wireName: r'instructions')
  String? get instructions;

  @BuiltValueField(wireName: r'assignedAt')
  DateTime get assignedAt;

  @BuiltValueField(wireName: r'dueAt')
  DateTime? get dueAt;

  @BuiltValueField(wireName: r'maxMarks')
  num? get maxMarks;

  @BuiltValueField(wireName: r'attachmentFileIds')
  BuiltList<int>? get attachmentFileIds;

  @BuiltValueSerializer(custom: true)
  static Serializer<AssignmentCreate> get serializer => _$AssignmentCreateSerializer();
}

class _$AssignmentCreateSerializer implements PrimitiveSerializer<AssignmentCreate> {
  @override
  final Iterable<Type> types = const [AssignmentCreate];

  @override
  final String wireName = r'AssignmentCreate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AssignmentCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'teachingAssignmentId';
    yield serializers.serialize(
      object.teachingAssignmentId,
      specifiedType: const FullType(int),
    );
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    if (object.instructions != null) {
      yield r'instructions';
      yield serializers.serialize(
        object.instructions,
        specifiedType: const FullType(String),
      );
    }
    yield r'assignedAt';
    yield serializers.serialize(
      object.assignedAt,
      specifiedType: const FullType(DateTime),
    );
    if (object.dueAt != null) {
      yield r'dueAt';
      yield serializers.serialize(
        object.dueAt,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.maxMarks != null) {
      yield r'maxMarks';
      yield serializers.serialize(
        object.maxMarks,
        specifiedType: const FullType(num),
      );
    }
    if (object.attachmentFileIds != null) {
      yield r'attachmentFileIds';
      yield serializers.serialize(
        object.attachmentFileIds,
        specifiedType: const FullType(BuiltList, [FullType(int)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    AssignmentCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  @override
  AssignmentCreate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return serializers.deserialize(serialized, specifiedType: FullType($AssignmentCreate)) as $AssignmentCreate;
  }
}


/// a concrete implementation of [AssignmentCreate], since [AssignmentCreate] is not instantiable
@BuiltValue(instantiable: true)
abstract class $AssignmentCreate implements AssignmentCreate, Built<$AssignmentCreate, $AssignmentCreateBuilder> {
  $AssignmentCreate._();

  factory $AssignmentCreate([void Function($AssignmentCreateBuilder)? updates]) = _$$AssignmentCreate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults($AssignmentCreateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<$AssignmentCreate> get serializer => _$$AssignmentCreateSerializer();
}

class _$$AssignmentCreateSerializer implements PrimitiveSerializer<$AssignmentCreate> {
  @override
  final Iterable<Type> types = const [$AssignmentCreate, _$$AssignmentCreate];

  @override
  final String wireName = r'$AssignmentCreate';

  @override
  Object serialize(
    Serializers serializers,
    $AssignmentCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return serializers.serialize(object, specifiedType: FullType(AssignmentCreate))!;
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AssignmentCreateBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'teachingAssignmentId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.teachingAssignmentId = valueDes;
          break;
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.title = valueDes;
          break;
        case r'instructions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.instructions = valueDes;
          break;
        case r'assignedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.assignedAt = valueDes;
          break;
        case r'dueAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.dueAt = valueDes;
          break;
        case r'maxMarks':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.maxMarks = valueDes;
          break;
        case r'attachmentFileIds':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(int)]),
          ) as BuiltList<int>?;
          if (valueDes == null) continue;
          result.attachmentFileIds.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  $AssignmentCreate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = $AssignmentCreateBuilder();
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

