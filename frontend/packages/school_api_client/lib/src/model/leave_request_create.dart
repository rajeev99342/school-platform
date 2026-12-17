//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:school_api_client/src/model/date.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'leave_request_create.g.dart';

/// LeaveRequestCreate
///
/// Properties:
/// * [studentId] - Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
/// * [startsOn] 
/// * [endsOn] 
/// * [reason] 
@BuiltValue(instantiable: false)
abstract class LeaveRequestCreate  {
  /// Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
  @BuiltValueField(wireName: r'studentId')
  int get studentId;

  @BuiltValueField(wireName: r'startsOn')
  Date get startsOn;

  @BuiltValueField(wireName: r'endsOn')
  Date get endsOn;

  @BuiltValueField(wireName: r'reason')
  String get reason;

  @BuiltValueSerializer(custom: true)
  static Serializer<LeaveRequestCreate> get serializer => _$LeaveRequestCreateSerializer();
}

class _$LeaveRequestCreateSerializer implements PrimitiveSerializer<LeaveRequestCreate> {
  @override
  final Iterable<Type> types = const [LeaveRequestCreate];

  @override
  final String wireName = r'LeaveRequestCreate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LeaveRequestCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'studentId';
    yield serializers.serialize(
      object.studentId,
      specifiedType: const FullType(int),
    );
    yield r'startsOn';
    yield serializers.serialize(
      object.startsOn,
      specifiedType: const FullType(Date),
    );
    yield r'endsOn';
    yield serializers.serialize(
      object.endsOn,
      specifiedType: const FullType(Date),
    );
    yield r'reason';
    yield serializers.serialize(
      object.reason,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    LeaveRequestCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  @override
  LeaveRequestCreate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return serializers.deserialize(serialized, specifiedType: FullType($LeaveRequestCreate)) as $LeaveRequestCreate;
  }
}


/// a concrete implementation of [LeaveRequestCreate], since [LeaveRequestCreate] is not instantiable
@BuiltValue(instantiable: true)
abstract class $LeaveRequestCreate implements LeaveRequestCreate, Built<$LeaveRequestCreate, $LeaveRequestCreateBuilder> {
  $LeaveRequestCreate._();

  factory $LeaveRequestCreate([void Function($LeaveRequestCreateBuilder)? updates]) = _$$LeaveRequestCreate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults($LeaveRequestCreateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<$LeaveRequestCreate> get serializer => _$$LeaveRequestCreateSerializer();
}

class _$$LeaveRequestCreateSerializer implements PrimitiveSerializer<$LeaveRequestCreate> {
  @override
  final Iterable<Type> types = const [$LeaveRequestCreate, _$$LeaveRequestCreate];

  @override
  final String wireName = r'$LeaveRequestCreate';

  @override
  Object serialize(
    Serializers serializers,
    $LeaveRequestCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return serializers.serialize(object, specifiedType: FullType(LeaveRequestCreate))!;
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required LeaveRequestCreateBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'studentId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.studentId = valueDes;
          break;
        case r'startsOn':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Date),
          ) as Date;
          result.startsOn = valueDes;
          break;
        case r'endsOn':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Date),
          ) as Date;
          result.endsOn = valueDes;
          break;
        case r'reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.reason = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  $LeaveRequestCreate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = $LeaveRequestCreateBuilder();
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

