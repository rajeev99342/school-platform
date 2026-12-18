//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:school_api_client/src/model/grade_level_status.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'grade_level_patch.g.dart';

/// JSON merge patch of a grade level; send only the fields to change, plus `version`. An explicit null returns 400 VALIDATION_FAILED; no field can be cleared. `code`, `id` and `schoolId` are read-only and return 400 VALIDATION_FAILED with a fieldErrors entry; any other unknown field is ignored.
///
/// Properties:
/// * [version] - The version last read. A stale value returns 409 VERSION_CONFLICT.
/// * [name] 
/// * [displayOrder] 
/// * [status] 
@BuiltValue()
abstract class GradeLevelPatch implements Built<GradeLevelPatch, GradeLevelPatchBuilder> {
  /// The version last read. A stale value returns 409 VERSION_CONFLICT.
  @BuiltValueField(wireName: r'version')
  int get version;

  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'displayOrder')
  int? get displayOrder;

  @BuiltValueField(wireName: r'status')
  GradeLevelStatus? get status;
  // enum statusEnum {  ACTIVE,  INACTIVE,  };

  GradeLevelPatch._();

  factory GradeLevelPatch([void updates(GradeLevelPatchBuilder b)]) = _$GradeLevelPatch;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(GradeLevelPatchBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<GradeLevelPatch> get serializer => _$GradeLevelPatchSerializer();
}

class _$GradeLevelPatchSerializer implements PrimitiveSerializer<GradeLevelPatch> {
  @override
  final Iterable<Type> types = const [GradeLevelPatch, _$GradeLevelPatch];

  @override
  final String wireName = r'GradeLevelPatch';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    GradeLevelPatch object, {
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
    if (object.displayOrder != null) {
      yield r'displayOrder';
      yield serializers.serialize(
        object.displayOrder,
        specifiedType: const FullType(int),
      );
    }
    if (object.status != null) {
      yield r'status';
      yield serializers.serialize(
        object.status,
        specifiedType: const FullType(GradeLevelStatus),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    GradeLevelPatch object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required GradeLevelPatchBuilder result,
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
        case r'displayOrder':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.displayOrder = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(GradeLevelStatus),
          ) as GradeLevelStatus?;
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
  GradeLevelPatch deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GradeLevelPatchBuilder();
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


