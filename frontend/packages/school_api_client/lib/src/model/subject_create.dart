//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'subject_create.g.dart';

/// SubjectCreate
///
/// Properties:
/// * [code] 
/// * [name] 
/// * [description] 
@BuiltValue(instantiable: false)
abstract class SubjectCreate  {
  @BuiltValueField(wireName: r'code')
  String get code;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'description')
  String? get description;

  @BuiltValueSerializer(custom: true)
  static Serializer<SubjectCreate> get serializer => _$SubjectCreateSerializer();
}

class _$SubjectCreateSerializer implements PrimitiveSerializer<SubjectCreate> {
  @override
  final Iterable<Type> types = const [SubjectCreate];

  @override
  final String wireName = r'SubjectCreate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SubjectCreate object, {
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
    if (object.description != null) {
      yield r'description';
      yield serializers.serialize(
        object.description,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    SubjectCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  @override
  SubjectCreate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return serializers.deserialize(serialized, specifiedType: FullType($SubjectCreate)) as $SubjectCreate;
  }
}


/// a concrete implementation of [SubjectCreate], since [SubjectCreate] is not instantiable
@BuiltValue(instantiable: true)
abstract class $SubjectCreate implements SubjectCreate, Built<$SubjectCreate, $SubjectCreateBuilder> {
  $SubjectCreate._();

  factory $SubjectCreate([void Function($SubjectCreateBuilder)? updates]) = _$$SubjectCreate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults($SubjectCreateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<$SubjectCreate> get serializer => _$$SubjectCreateSerializer();
}

class _$$SubjectCreateSerializer implements PrimitiveSerializer<$SubjectCreate> {
  @override
  final Iterable<Type> types = const [$SubjectCreate, _$$SubjectCreate];

  @override
  final String wireName = r'$SubjectCreate';

  @override
  Object serialize(
    Serializers serializers,
    $SubjectCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return serializers.serialize(object, specifiedType: FullType(SubjectCreate))!;
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SubjectCreateBuilder result,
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
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.description = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  $SubjectCreate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = $SubjectCreateBuilder();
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

