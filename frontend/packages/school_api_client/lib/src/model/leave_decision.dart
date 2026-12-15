//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'leave_decision.g.dart';

/// LeaveDecision
///
/// Properties:
/// * [decision] 
/// * [reviewerNote] 
@BuiltValue()
abstract class LeaveDecision implements Built<LeaveDecision, LeaveDecisionBuilder> {
  @BuiltValueField(wireName: r'decision')
  LeaveDecisionDecisionEnum get decision;
  // enum decisionEnum {  APPROVE,  REJECT,  };

  @BuiltValueField(wireName: r'reviewerNote')
  String? get reviewerNote;

  LeaveDecision._();

  factory LeaveDecision([void updates(LeaveDecisionBuilder b)]) = _$LeaveDecision;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LeaveDecisionBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<LeaveDecision> get serializer => _$LeaveDecisionSerializer();
}

class _$LeaveDecisionSerializer implements PrimitiveSerializer<LeaveDecision> {
  @override
  final Iterable<Type> types = const [LeaveDecision, _$LeaveDecision];

  @override
  final String wireName = r'LeaveDecision';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LeaveDecision object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'decision';
    yield serializers.serialize(
      object.decision,
      specifiedType: const FullType(LeaveDecisionDecisionEnum),
    );
    if (object.reviewerNote != null) {
      yield r'reviewerNote';
      yield serializers.serialize(
        object.reviewerNote,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    LeaveDecision object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required LeaveDecisionBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'decision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(LeaveDecisionDecisionEnum),
          ) as LeaveDecisionDecisionEnum;
          result.decision = valueDes;
          break;
        case r'reviewerNote':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.reviewerNote = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  LeaveDecision deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = LeaveDecisionBuilder();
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


class LeaveDecisionDecisionEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'APPROVE')
  static const LeaveDecisionDecisionEnum APPROVE = _$leaveDecisionDecisionEnum_APPROVE;
  @BuiltValueEnumConst(wireName: r'REJECT')
  static const LeaveDecisionDecisionEnum REJECT = _$leaveDecisionDecisionEnum_REJECT;

  static Serializer<LeaveDecisionDecisionEnum> get serializer => _$leaveDecisionDecisionEnumSerializer;

  const LeaveDecisionDecisionEnum._(String name): super(name);

  static BuiltSet<LeaveDecisionDecisionEnum> get values => _$leaveDecisionDecisionEnumValues;
  static LeaveDecisionDecisionEnum valueOf(String name) => _$leaveDecisionDecisionEnumValueOf(name);
}

