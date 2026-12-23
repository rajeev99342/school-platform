//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:school_api_client/src/model/subject_status.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'subject_patch.g.dart';

/// JSON merge patch of a subject; send only the fields to change, plus `version`. Send an empty string \"\" to clear description; an explicit null returns 400 VALIDATION_FAILED. name cannot be cleared. `code`, `id`, `schoolId` and `isActive` are read-only and return 400 VALIDATION_FAILED with a fieldErrors entry (change `status` instead); any other unknown field is ignored.
///
/// Properties:
/// * [version] - The version last read. A stale value returns 409 VERSION_CONFLICT.
/// * [name] 
/// * [description] - Empty string clears it.
/// * [status] 
@BuiltValue()
abstract class SubjectPatch implements Built<SubjectPatch, SubjectPatchBuilder> {
  /// The version last read. A stale value returns 409 VERSION_CONFLICT.
  @BuiltValueField(wireName: r'version')
  int get version;

  @BuiltValueField(wireName: r'name')
  String? get name;

  /// Empty string clears it.
  @BuiltValueField(wireName: r'description')
  String? get description;

  @BuiltValueField(wireName: r'status')
  SubjectStatus? get status;
  // enum statusEnum {  ACTIVE,  INACTIVE,  };

  SubjectPatch._();

  factory SubjectPatch([void updates(SubjectPatchBuilder b)]) = _$SubjectPatch;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SubjectPatchBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SubjectPatch> get serializer => _$SubjectPatchSerializer();
}

class _$SubjectPatchSerializer implements PrimitiveSerializer<SubjectPatch> {
  @override
  final Iterable<Type> types = const [SubjectPatch, _$SubjectPatch];

  @override
  final String wireName = r'SubjectPatch';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SubjectPatch object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'version';
    yield serializers.serialize(
      object.version,
      specifiedType: const FullType(int),
    );
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType(String),
      );
    }
    if (object.description != null) {
      yield r'description';
      yield serializers.serialize(
        object.description,
        specifiedType: const FullType(String),
      );
    }
    if (object.status != null) {
      yield r'status';
      yield serializers.serialize(
        object.status,
        specifiedType: const FullType(SubjectStatus),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    SubjectPatch object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SubjectPatchBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.version = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.name = valueDes;
          break;
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.description = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(SubjectStatus),
          ) as SubjectStatus?;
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
  SubjectPatch deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SubjectPatchBuilder();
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


