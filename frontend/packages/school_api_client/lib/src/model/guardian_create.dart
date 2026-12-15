//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'guardian_create.g.dart';

/// GuardianCreate
///
/// Properties:
/// * [fullName] 
/// * [email] 
/// * [phone] 
/// * [preferredLanguage] 
@BuiltValue(instantiable: false)
abstract class GuardianCreate  {
  @BuiltValueField(wireName: r'fullName')
  String get fullName;

  @BuiltValueField(wireName: r'email')
  String? get email;

  @BuiltValueField(wireName: r'phone')
  String? get phone;

  @BuiltValueField(wireName: r'preferredLanguage')
  String? get preferredLanguage;

  @BuiltValueSerializer(custom: true)
  static Serializer<GuardianCreate> get serializer => _$GuardianCreateSerializer();
}

class _$GuardianCreateSerializer implements PrimitiveSerializer<GuardianCreate> {
  @override
  final Iterable<Type> types = const [GuardianCreate];

  @override
  final String wireName = r'GuardianCreate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    GuardianCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'fullName';
    yield serializers.serialize(
      object.fullName,
      specifiedType: const FullType(String),
    );
    if (object.email != null) {
      yield r'email';
      yield serializers.serialize(
        object.email,
        specifiedType: const FullType(String),
      );
    }
    if (object.phone != null) {
      yield r'phone';
      yield serializers.serialize(
        object.phone,
        specifiedType: const FullType(String),
      );
    }
    if (object.preferredLanguage != null) {
      yield r'preferredLanguage';
      yield serializers.serialize(
        object.preferredLanguage,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    GuardianCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  @override
  GuardianCreate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return serializers.deserialize(serialized, specifiedType: FullType($GuardianCreate)) as $GuardianCreate;
  }
}


/// a concrete implementation of [GuardianCreate], since [GuardianCreate] is not instantiable
@BuiltValue(instantiable: true)
abstract class $GuardianCreate implements GuardianCreate, Built<$GuardianCreate, $GuardianCreateBuilder> {
  $GuardianCreate._();

  factory $GuardianCreate([void Function($GuardianCreateBuilder)? updates]) = _$$GuardianCreate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults($GuardianCreateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<$GuardianCreate> get serializer => _$$GuardianCreateSerializer();
}

class _$$GuardianCreateSerializer implements PrimitiveSerializer<$GuardianCreate> {
  @override
  final Iterable<Type> types = const [$GuardianCreate, _$$GuardianCreate];

  @override
  final String wireName = r'$GuardianCreate';

  @override
  Object serialize(
    Serializers serializers,
    $GuardianCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return serializers.serialize(object, specifiedType: FullType(GuardianCreate))!;
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required GuardianCreateBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'fullName':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.fullName = valueDes;
          break;
        case r'email':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.email = valueDes;
          break;
        case r'phone':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.phone = valueDes;
          break;
        case r'preferredLanguage':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.preferredLanguage = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  $GuardianCreate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = $GuardianCreateBuilder();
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

