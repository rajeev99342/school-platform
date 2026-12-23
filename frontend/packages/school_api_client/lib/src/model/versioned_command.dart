//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'versioned_command.g.dart';

/// Body of a state-change command (set current, archive); carries the version last read.
///
/// Properties:
/// * [version] - The version last read. A stale value returns 409 VERSION_CONFLICT.
@BuiltValue()
abstract class VersionedCommand implements Built<VersionedCommand, VersionedCommandBuilder> {
  /// The version last read. A stale value returns 409 VERSION_CONFLICT.
  @BuiltValueField(wireName: r'version')
  int get version;

  VersionedCommand._();

  factory VersionedCommand([void updates(VersionedCommandBuilder b)]) = _$VersionedCommand;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(VersionedCommandBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<VersionedCommand> get serializer => _$VersionedCommandSerializer();
}

class _$VersionedCommandSerializer implements PrimitiveSerializer<VersionedCommand> {
  @override
  final Iterable<Type> types = const [VersionedCommand, _$VersionedCommand];

  @override
  final String wireName = r'VersionedCommand';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    VersionedCommand object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'version';
    yield serializers.serialize(
      object.version,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    VersionedCommand object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required VersionedCommandBuilder result,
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  VersionedCommand deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = VersionedCommandBuilder();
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


