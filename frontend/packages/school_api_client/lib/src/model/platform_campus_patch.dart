//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:school_api_client/src/model/postal_address_patch.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'platform_campus_patch.g.dart';

/// JSON merge patch of a school's default campus by the Platform Admin: name and address only; send only the fields to change, plus `version`. Clearing and whitespace rules are those of CampusPatch: \"\" clears an optional address field, an explicit null returns 400 VALIDATION_FAILED, and values are never trimmed. name cannot be cleared. `id`, `code`, `schoolId`, `isDefault` and `status` cannot be changed here and return 400 VALIDATION_FAILED with a fieldErrors entry; any other unknown field is ignored.
///
/// Properties:
/// * [version] - The campus version last read (PlatformSchool.defaultCampus.version). A stale value returns 409 VERSION_CONFLICT.
/// * [name] 
/// * [address] 
@BuiltValue()
abstract class PlatformCampusPatch implements Built<PlatformCampusPatch, PlatformCampusPatchBuilder> {
  /// The campus version last read (PlatformSchool.defaultCampus.version). A stale value returns 409 VERSION_CONFLICT.
  @BuiltValueField(wireName: r'version')
  int get version;

  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'address')
  PostalAddressPatch? get address;

  PlatformCampusPatch._();

  factory PlatformCampusPatch([void updates(PlatformCampusPatchBuilder b)]) = _$PlatformCampusPatch;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PlatformCampusPatchBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PlatformCampusPatch> get serializer => _$PlatformCampusPatchSerializer();
}

class _$PlatformCampusPatchSerializer implements PrimitiveSerializer<PlatformCampusPatch> {
  @override
  final Iterable<Type> types = const [PlatformCampusPatch, _$PlatformCampusPatch];

  @override
  final String wireName = r'PlatformCampusPatch';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PlatformCampusPatch object, {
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
    if (object.address != null) {
      yield r'address';
      yield serializers.serialize(
        object.address,
        specifiedType: const FullType(PostalAddressPatch),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    PlatformCampusPatch object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PlatformCampusPatchBuilder result,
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
        case r'address':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(PostalAddressPatch),
          ) as PostalAddressPatch?;
          if (valueDes == null) continue;
          result.address.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PlatformCampusPatch deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PlatformCampusPatchBuilder();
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


