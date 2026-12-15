//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'dart:core';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:one_of/one_of.dart';

part 'dashboard_summary_widgets_inner_value.g.dart';

/// DashboardSummaryWidgetsInnerValue
@BuiltValue()
abstract class DashboardSummaryWidgetsInnerValue implements Built<DashboardSummaryWidgetsInnerValue, DashboardSummaryWidgetsInnerValueBuilder> {
  /// One Of [String], [int], [num]
  OneOf get oneOf;

  DashboardSummaryWidgetsInnerValue._();

  factory DashboardSummaryWidgetsInnerValue([void updates(DashboardSummaryWidgetsInnerValueBuilder b)]) = _$DashboardSummaryWidgetsInnerValue;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DashboardSummaryWidgetsInnerValueBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DashboardSummaryWidgetsInnerValue> get serializer => _$DashboardSummaryWidgetsInnerValueSerializer();
}

class _$DashboardSummaryWidgetsInnerValueSerializer implements PrimitiveSerializer<DashboardSummaryWidgetsInnerValue> {
  @override
  final Iterable<Type> types = const [DashboardSummaryWidgetsInnerValue, _$DashboardSummaryWidgetsInnerValue];

  @override
  final String wireName = r'DashboardSummaryWidgetsInnerValue';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DashboardSummaryWidgetsInnerValue object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
  }

  @override
  Object serialize(
    Serializers serializers,
    DashboardSummaryWidgetsInnerValue object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final oneOf = object.oneOf;
    return serializers.serialize(oneOf.value, specifiedType: FullType(oneOf.valueType))!;
  }

  @override
  DashboardSummaryWidgetsInnerValue deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DashboardSummaryWidgetsInnerValueBuilder();
    Object? oneOfDataSrc;
    final targetType = const FullType(OneOf, [FullType(String), FullType(num), FullType(int), ]);
    oneOfDataSrc = serialized;
    result.oneOf = serializers.deserialize(oneOfDataSrc, specifiedType: targetType) as OneOf;
    return result.build();
  }
}


