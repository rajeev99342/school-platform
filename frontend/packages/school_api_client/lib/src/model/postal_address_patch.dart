//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'postal_address_patch.g.dart';

/// Merge patch of a campus address: fields not sent stay unchanged, and an empty string \"\" clears a field (null is not used; see SchoolProfilePatch). Values are never trimmed.
///
/// Properties:
/// * [line1] 
/// * [line2] 
/// * [city] 
/// * [district] 
/// * [state] - A current ISO 3166-2:IN subdivision suffix (`^[A-Z]{2}$`; post-2023 codes such as CG, OD, TS, UK, DH), checked by the server against that list; empty string clears it.
/// * [pinCode] - Six-digit PIN code (`^[1-9][0-9]{5}$`); empty string clears it.
/// * [mapUrl] - An https URL; empty string clears it.
@BuiltValue()
abstract class PostalAddressPatch implements Built<PostalAddressPatch, PostalAddressPatchBuilder> {
  @BuiltValueField(wireName: r'line1')
  String? get line1;

  @BuiltValueField(wireName: r'line2')
  String? get line2;

  @BuiltValueField(wireName: r'city')
  String? get city;

  @BuiltValueField(wireName: r'district')
  String? get district;

  /// A current ISO 3166-2:IN subdivision suffix (`^[A-Z]{2}$`; post-2023 codes such as CG, OD, TS, UK, DH), checked by the server against that list; empty string clears it.
  @BuiltValueField(wireName: r'state')
  String? get state;

  /// Six-digit PIN code (`^[1-9][0-9]{5}$`); empty string clears it.
  @BuiltValueField(wireName: r'pinCode')
  String? get pinCode;

  /// An https URL; empty string clears it.
  @BuiltValueField(wireName: r'mapUrl')
  String? get mapUrl;

  PostalAddressPatch._();

  factory PostalAddressPatch([void updates(PostalAddressPatchBuilder b)]) = _$PostalAddressPatch;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PostalAddressPatchBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PostalAddressPatch> get serializer => _$PostalAddressPatchSerializer();
}

class _$PostalAddressPatchSerializer implements PrimitiveSerializer<PostalAddressPatch> {
  @override
  final Iterable<Type> types = const [PostalAddressPatch, _$PostalAddressPatch];

  @override
  final String wireName = r'PostalAddressPatch';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PostalAddressPatch object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.line1 != null) {
      yield r'line1';
      yield serializers.serialize(
        object.line1,
        specifiedType: const FullType(String),
      );
    }
    if (object.line2 != null) {
      yield r'line2';
      yield serializers.serialize(
        object.line2,
        specifiedType: const FullType(String),
      );
    }
    if (object.city != null) {
      yield r'city';
      yield serializers.serialize(
        object.city,
        specifiedType: const FullType(String),
      );
    }
    if (object.district != null) {
      yield r'district';
      yield serializers.serialize(
        object.district,
        specifiedType: const FullType(String),
      );
    }
    if (object.state != null) {
      yield r'state';
      yield serializers.serialize(
        object.state,
        specifiedType: const FullType(String),
      );
    }
    if (object.pinCode != null) {
      yield r'pinCode';
      yield serializers.serialize(
        object.pinCode,
        specifiedType: const FullType(String),
      );
    }
    if (object.mapUrl != null) {
      yield r'mapUrl';
      yield serializers.serialize(
        object.mapUrl,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    PostalAddressPatch object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PostalAddressPatchBuilder result,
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
  PostalAddressPatch deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PostalAddressPatchBuilder();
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


