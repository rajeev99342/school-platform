//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:school_api_client/src/model/postal_address.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'campus_create.g.dart';

/// Unknown fields are ignored; schoolId is never accepted as tenant authority.
///
/// Properties:
/// * [code] - Unique in the school (case-insensitively), immutable after creation, and reserved even after the campus is deactivated.
/// * [name] 
/// * [address] 
/// * [isDefault] - Make the new campus the default. The school's first campus is always the default.
@BuiltValue()
abstract class CampusCreate implements Built<CampusCreate, CampusCreateBuilder> {
  /// Unique in the school (case-insensitively), immutable after creation, and reserved even after the campus is deactivated.
  @BuiltValueField(wireName: r'code')
  String get code;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'address')
  PostalAddress get address;

  /// Make the new campus the default. The school's first campus is always the default.
  @BuiltValueField(wireName: r'isDefault')
  bool? get isDefault;

  CampusCreate._();

  factory CampusCreate([void updates(CampusCreateBuilder b)]) = _$CampusCreate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CampusCreateBuilder b) => b
      ..isDefault = false;

  @BuiltValueSerializer(custom: true)
  static Serializer<CampusCreate> get serializer => _$CampusCreateSerializer();
}

class _$CampusCreateSerializer implements PrimitiveSerializer<CampusCreate> {
  @override
  final Iterable<Type> types = const [CampusCreate, _$CampusCreate];

  @override
  final String wireName = r'CampusCreate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CampusCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(String),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'address';
    yield serializers.serialize(
      object.address,
      specifiedType: const FullType(PostalAddress),
    );
    if (object.isDefault != null) {
      yield r'isDefault';
      yield serializers.serialize(
        object.isDefault,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    CampusCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CampusCreateBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.code = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'address':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(PostalAddress),
          ) as PostalAddress;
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CampusCreate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CampusCreateBuilder();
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


