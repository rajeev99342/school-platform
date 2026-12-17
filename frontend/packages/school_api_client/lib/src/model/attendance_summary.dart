//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'attendance_summary.g.dart';

/// AttendanceSummary
///
/// Properties:
/// * [studentId] - Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
/// * [workingDays] 
/// * [presentDays] 
/// * [absentDays] 
/// * [excusedDays] 
/// * [percentage] 
/// * [threshold] 
/// * [riskStatus] 
@BuiltValue()
abstract class AttendanceSummary implements Built<AttendanceSummary, AttendanceSummaryBuilder> {
  /// Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
  @BuiltValueField(wireName: r'studentId')
  int? get studentId;

  @BuiltValueField(wireName: r'workingDays')
  int? get workingDays;

  @BuiltValueField(wireName: r'presentDays')
  int? get presentDays;

  @BuiltValueField(wireName: r'absentDays')
  int? get absentDays;

  @BuiltValueField(wireName: r'excusedDays')
  int? get excusedDays;

  @BuiltValueField(wireName: r'percentage')
  num? get percentage;

  @BuiltValueField(wireName: r'threshold')
  num? get threshold;

  @BuiltValueField(wireName: r'riskStatus')
  AttendanceSummaryRiskStatusEnum? get riskStatus;
  // enum riskStatusEnum {  OK,  WARNING,  CRITICAL,  };

  AttendanceSummary._();

  factory AttendanceSummary([void updates(AttendanceSummaryBuilder b)]) = _$AttendanceSummary;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AttendanceSummaryBuilder b) => b
      ..threshold = 75;

  @BuiltValueSerializer(custom: true)
  static Serializer<AttendanceSummary> get serializer => _$AttendanceSummarySerializer();
}

class _$AttendanceSummarySerializer implements PrimitiveSerializer<AttendanceSummary> {
  @override
  final Iterable<Type> types = const [AttendanceSummary, _$AttendanceSummary];

  @override
  final String wireName = r'AttendanceSummary';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AttendanceSummary object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.studentId != null) {
      yield r'studentId';
      yield serializers.serialize(
        object.studentId,
        specifiedType: const FullType(int),
      );
    }
    if (object.workingDays != null) {
      yield r'workingDays';
      yield serializers.serialize(
        object.workingDays,
        specifiedType: const FullType(int),
      );
    }
    if (object.presentDays != null) {
      yield r'presentDays';
      yield serializers.serialize(
        object.presentDays,
        specifiedType: const FullType(int),
      );
    }
    if (object.absentDays != null) {
      yield r'absentDays';
      yield serializers.serialize(
        object.absentDays,
        specifiedType: const FullType(int),
      );
    }
    if (object.excusedDays != null) {
      yield r'excusedDays';
      yield serializers.serialize(
        object.excusedDays,
        specifiedType: const FullType(int),
      );
    }
    if (object.percentage != null) {
      yield r'percentage';
      yield serializers.serialize(
        object.percentage,
        specifiedType: const FullType(num),
      );
    }
    if (object.threshold != null) {
      yield r'threshold';
      yield serializers.serialize(
        object.threshold,
        specifiedType: const FullType(num),
      );
    }
    if (object.riskStatus != null) {
      yield r'riskStatus';
      yield serializers.serialize(
        object.riskStatus,
        specifiedType: const FullType(AttendanceSummaryRiskStatusEnum),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    AttendanceSummary object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AttendanceSummaryBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'studentId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.studentId = valueDes;
          break;
        case r'workingDays':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.workingDays = valueDes;
          break;
        case r'presentDays':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.presentDays = valueDes;
          break;
        case r'absentDays':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.absentDays = valueDes;
          break;
        case r'excusedDays':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.excusedDays = valueDes;
          break;
        case r'percentage':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.percentage = valueDes;
          break;
        case r'threshold':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.threshold = valueDes;
          break;
        case r'riskStatus':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(AttendanceSummaryRiskStatusEnum),
          ) as AttendanceSummaryRiskStatusEnum?;
          if (valueDes == null) continue;
          result.riskStatus = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AttendanceSummary deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AttendanceSummaryBuilder();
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


class AttendanceSummaryRiskStatusEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'OK')
  static const AttendanceSummaryRiskStatusEnum OK = _$attendanceSummaryRiskStatusEnum_OK;
  @BuiltValueEnumConst(wireName: r'WARNING')
  static const AttendanceSummaryRiskStatusEnum WARNING = _$attendanceSummaryRiskStatusEnum_WARNING;
  @BuiltValueEnumConst(wireName: r'CRITICAL')
  static const AttendanceSummaryRiskStatusEnum CRITICAL = _$attendanceSummaryRiskStatusEnum_CRITICAL;

  static Serializer<AttendanceSummaryRiskStatusEnum> get serializer => _$attendanceSummaryRiskStatusEnumSerializer;

  const AttendanceSummaryRiskStatusEnum._(String name): super(name);

  static BuiltSet<AttendanceSummaryRiskStatusEnum> get values => _$attendanceSummaryRiskStatusEnumValues;
  static AttendanceSummaryRiskStatusEnum valueOf(String name) => _$attendanceSummaryRiskStatusEnumValueOf(name);
}

