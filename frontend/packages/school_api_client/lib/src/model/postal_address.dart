//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'postal_address.g.dart';

/// Postal address of a campus (ADR-027). Every field is optional; unset fields are null or absent in responses. In CampusCreate, omit a field to leave it unset; an empty string there returns 400 VALIDATION_FAILED.
///
/// Properties:
/// * [line1] 
/// * [line2] 
/// * [city] 
/// * [district] 
/// * [state] - A current ISO 3166-2:IN subdivision code without the `IN-` prefix, for example KA for Karnataka or DL for Delhi. Post-2023 codes apply (for example CG, OD, TS, UK, DH); the server checks the value against that list and returns 400 VALIDATION_FAILED for any other code.
/// * [pinCode] - Six-digit Indian PIN code.
/// * [mapUrl] - An https link to a map location.
@BuiltValue()
abstract class PostalAddress implements Built<PostalAddress, PostalAddressBuilder> {
  @BuiltValueField(wireName: r'line1')
  String? get line1;

  @BuiltValueField(wireName: r'line2')
  String? get line2;

  @BuiltValueField(wireName: r'city')
  String? get city;

  @BuiltValueField(wireName: r'district')
  String? get district;

  /// A current ISO 3166-2:IN subdivision code without the `IN-` prefix, for example KA for Karnataka or DL for Delhi. Post-2023 codes apply (for example CG, OD, TS, UK, DH); the server checks the value against that list and returns 400 VALIDATION_FAILED for any other code.
  @BuiltValueField(wireName: r'state')
  String? get state;

  /// Six-digit Indian PIN code.
  @BuiltValueField(wireName: r'pinCode')
  String? get pinCode;

  /// An https link to a map location.
  @BuiltValueField(wireName: r'mapUrl')
  String? get mapUrl;

  PostalAddress._();

  factory PostalAddress([void updates(PostalAddressBuilder b)]) = _$PostalAddress;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PostalAddressBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PostalAddress> get serializer => _$PostalAddressSerializer();
}

class _$PostalAddressSerializer implements PrimitiveSerializer<PostalAddress> {
  @override
  final Iterable<Type> types = const [PostalAddress, _$PostalAddress];

  @override
  final String wireName = r'PostalAddress';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PostalAddress object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.line1 != null) {
      yield r'line1';
      yield serializers.serialize(
        object.line1,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.line2 != null) {
      yield r'line2';
      yield serializers.serialize(
        object.line2,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.city != null) {
      yield r'city';
      yield serializers.serialize(
        object.city,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.district != null) {
      yield r'district';
      yield serializers.serialize(
        object.district,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.state != null) {
      yield r'state';
      yield serializers.serialize(
        object.state,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.pinCode != null) {
      yield r'pinCode';
      yield serializers.serialize(
        object.pinCode,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.mapUrl != null) {
      yield r'mapUrl';
      yield serializers.serialize(
        object.mapUrl,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    PostalAddress object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PostalAddressBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'line1':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.line1 = valueDes;
          break;
        case r'line2':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.line2 = valueDes;
          break;
        case r'city':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.city = valueDes;
          break;
        case r'district':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.district = valueDes;
          break;
        case r'state':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.state = valueDes;
          break;
        case r'pinCode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.pinCode = valueDes;
          break;
        case r'mapUrl':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.mapUrl = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PostalAddress deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PostalAddressBuilder();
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


