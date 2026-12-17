//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'section_create.g.dart';

/// SectionCreate
///
/// Properties:
/// * [campusId] - Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
/// * [gradeLevelId] - Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
/// * [name] 
/// * [capacity] 
@BuiltValue(instantiable: false)
abstract class SectionCreate  {
  /// Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
  @BuiltValueField(wireName: r'campusId')
  int get campusId;

  /// Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
  @BuiltValueField(wireName: r'gradeLevelId')
  int get gradeLevelId;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'capacity')
  int? get capacity;

  @BuiltValueSerializer(custom: true)
  static Serializer<SectionCreate> get serializer => _$SectionCreateSerializer();
}

class _$SectionCreateSerializer implements PrimitiveSerializer<SectionCreate> {
  @override
  final Iterable<Type> types = const [SectionCreate];

  @override
  final String wireName = r'SectionCreate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SectionCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'campusId';
    yield serializers.serialize(
      object.campusId,
      specifiedType: const FullType(int),
    );
    yield r'gradeLevelId';
    yield serializers.serialize(
      object.gradeLevelId,
      specifiedType: const FullType(int),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    if (object.capacity != null) {
      yield r'capacity';
      yield serializers.serialize(
        object.capacity,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    SectionCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  @override
  SectionCreate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return serializers.deserialize(serialized, specifiedType: FullType($SectionCreate)) as $SectionCreate;
  }
}


/// a concrete implementation of [SectionCreate], since [SectionCreate] is not instantiable
@BuiltValue(instantiable: true)
abstract class $SectionCreate implements SectionCreate, Built<$SectionCreate, $SectionCreateBuilder> {
  $SectionCreate._();

  factory $SectionCreate([void Function($SectionCreateBuilder)? updates]) = _$$SectionCreate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults($SectionCreateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<$SectionCreate> get serializer => _$$SectionCreateSerializer();
}

class _$$SectionCreateSerializer implements PrimitiveSerializer<$SectionCreate> {
  @override
  final Iterable<Type> types = const [$SectionCreate, _$$SectionCreate];

  @override
  final String wireName = r'$SectionCreate';

  @override
  Object serialize(
    Serializers serializers,
    $SectionCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return serializers.serialize(object, specifiedType: FullType(SectionCreate))!;
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SectionCreateBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'campusId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.campusId = valueDes;
          break;
        case r'gradeLevelId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.gradeLevelId = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'capacity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.capacity = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  $SectionCreate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = $SectionCreateBuilder();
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

