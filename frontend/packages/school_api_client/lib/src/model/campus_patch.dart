//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:school_api_client/src/model/campus_status.dart';
import 'package:school_api_client/src/model/postal_address_patch.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'campus_patch.g.dart';

/// JSON merge patch of a campus; send only the fields to change, plus `version`. Clearing and whitespace rules are those of SchoolProfilePatch: \"\" clears an optional address field, an explicit null returns 400 VALIDATION_FAILED, and values are never trimmed. name cannot be cleared. `code`, `id` and `schoolId` are read-only and return 400 VALIDATION_FAILED with a fieldErrors entry; any other unknown field is ignored. See updateCampus for the state rules (409 CAMPUS_STATE_CONFLICT).
///
/// Properties:
/// * [version] - The version last read. A stale value returns 409 VERSION_CONFLICT.
/// * [name] 
/// * [address] 
/// * [isDefault] - true makes this campus the default (it must be ACTIVE). false on the current default returns 409 CAMPUS_STATE_CONFLICT.
/// * [status] 
@BuiltValue()
abstract class CampusPatch implements Built<CampusPatch, CampusPatchBuilder> {
  /// The version last read. A stale value returns 409 VERSION_CONFLICT.
  @BuiltValueField(wireName: r'version')
  int get version;

  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'address')
  PostalAddressPatch? get address;

  /// true makes this campus the default (it must be ACTIVE). false on the current default returns 409 CAMPUS_STATE_CONFLICT.
  @BuiltValueField(wireName: r'isDefault')
  bool? get isDefault;

  @BuiltValueField(wireName: r'status')
  CampusStatus? get status;
  // enum statusEnum {  ACTIVE,  INACTIVE,  };

  CampusPatch._();

  factory CampusPatch([void updates(CampusPatchBuilder b)]) = _$CampusPatch;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CampusPatchBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CampusPatch> get serializer => _$CampusPatchSerializer();
}

class _$CampusPatchSerializer implements PrimitiveSerializer<CampusPatch> {
  @override
  final Iterable<Type> types = const [CampusPatch, _$CampusPatch];

  @override
  final String wireName = r'CampusPatch';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CampusPatch object, {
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
    if (object.isDefault != null) {
      yield r'isDefault';
      yield serializers.serialize(
        object.isDefault,
        specifiedType: const FullType(bool),
      );
    }
    if (object.status != null) {
      yield r'status';
      yield serializers.serialize(
        object.status,
        specifiedType: const FullType(CampusStatus),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    CampusPatch object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CampusPatchBuilder result,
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
        case r'isDefault':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isDefault = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(CampusStatus),
          ) as CampusStatus?;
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
  CampusPatch deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CampusPatchBuilder();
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


