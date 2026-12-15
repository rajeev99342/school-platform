//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'grade_level_create.g.dart';

/// GradeLevelCreate
///
/// Properties:
/// * [code] 
/// * [name] 
/// * [displayOrder] 
@BuiltValue(instantiable: false)
abstract class GradeLevelCreate  {
  @BuiltValueField(wireName: r'code')
  String get code;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'displayOrder')
  int get displayOrder;

  @BuiltValueSerializer(custom: true)
  static Serializer<GradeLevelCreate> get serializer => _$GradeLevelCreateSerializer();
}

class _$GradeLevelCreateSerializer implements PrimitiveSerializer<GradeLevelCreate> {
  @override
  final Iterable<Type> types = const [GradeLevelCreate];

  @override
  final String wireName = r'GradeLevelCreate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    GradeLevelCreate object, {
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
    yield r'displayOrder';
    yield serializers.serialize(
      object.displayOrder,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    GradeLevelCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  @override
  GradeLevelCreate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return serializers.deserialize(serialized, specifiedType: FullType($GradeLevelCreate)) as $GradeLevelCreate;
  }
}


/// a concrete implementation of [GradeLevelCreate], since [GradeLevelCreate] is not instantiable
@BuiltValue(instantiable: true)
abstract class $GradeLevelCreate implements GradeLevelCreate, Built<$GradeLevelCreate, $GradeLevelCreateBuilder> {
  $GradeLevelCreate._();

  factory $GradeLevelCreate([void Function($GradeLevelCreateBuilder)? updates]) = _$$GradeLevelCreate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults($GradeLevelCreateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<$GradeLevelCreate> get serializer => _$$GradeLevelCreateSerializer();
}

class _$$GradeLevelCreateSerializer implements PrimitiveSerializer<$GradeLevelCreate> {
  @override
  final Iterable<Type> types = const [$GradeLevelCreate, _$$GradeLevelCreate];

  @override
  final String wireName = r'$GradeLevelCreate';

  @override
  Object serialize(
    Serializers serializers,
    $GradeLevelCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return serializers.serialize(object, specifiedType: FullType(GradeLevelCreate))!;
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required GradeLevelCreateBuilder result,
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
        case r'displayOrder':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.displayOrder = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  $GradeLevelCreate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = $GradeLevelCreateBuilder();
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

