//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'campus_create.g.dart';

/// CampusCreate
///
/// Properties:
/// * [code] 
/// * [name] 
/// * [address] 
/// * [isDefault] 
@BuiltValue(instantiable: false)
abstract class CampusCreate  {
  @BuiltValueField(wireName: r'code')
  String get code;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'address')
  BuiltMap<String, JsonObject?>? get address;

  @BuiltValueField(wireName: r'isDefault')
  bool? get isDefault;

  @BuiltValueSerializer(custom: true)
  static Serializer<CampusCreate> get serializer => _$CampusCreateSerializer();
}

class _$CampusCreateSerializer implements PrimitiveSerializer<CampusCreate> {
  @override
  final Iterable<Type> types = const [CampusCreate];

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
    if (object.address != null) {
      yield r'address';
      yield serializers.serialize(
        object.address,
        specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
      );
    }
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

  @override
  CampusCreate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return serializers.deserialize(serialized, specifiedType: FullType($CampusCreate)) as $CampusCreate;
  }
}


/// a concrete implementation of [CampusCreate], since [CampusCreate] is not instantiable
@BuiltValue(instantiable: true)
abstract class $CampusCreate implements CampusCreate, Built<$CampusCreate, $CampusCreateBuilder> {
  $CampusCreate._();

  factory $CampusCreate([void Function($CampusCreateBuilder)? updates]) = _$$CampusCreate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults($CampusCreateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<$CampusCreate> get serializer => _$$CampusCreateSerializer();
}

class _$$CampusCreateSerializer implements PrimitiveSerializer<$CampusCreate> {
  @override
  final Iterable<Type> types = const [$CampusCreate, _$$CampusCreate];

  @override
  final String wireName = r'$CampusCreate';

  @override
  Object serialize(
    Serializers serializers,
    $CampusCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return serializers.serialize(object, specifiedType: FullType(CampusCreate))!;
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
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>?;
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  $CampusCreate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = $CampusCreateBuilder();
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

