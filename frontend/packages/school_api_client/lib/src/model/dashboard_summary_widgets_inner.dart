//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:school_api_client/src/model/dashboard_summary_widgets_inner_value.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'dashboard_summary_widgets_inner.g.dart';

/// DashboardSummaryWidgetsInner
///
/// Properties:
/// * [key] 
/// * [label] 
/// * [value] 
/// * [trend] 
@BuiltValue()
abstract class DashboardSummaryWidgetsInner implements Built<DashboardSummaryWidgetsInner, DashboardSummaryWidgetsInnerBuilder> {
  @BuiltValueField(wireName: r'key')
  String? get key;

  @BuiltValueField(wireName: r'label')
  String? get label;

  @BuiltValueField(wireName: r'value')
  DashboardSummaryWidgetsInnerValue? get value;

  @BuiltValueField(wireName: r'trend')
  String? get trend;

  DashboardSummaryWidgetsInner._();

  factory DashboardSummaryWidgetsInner([void updates(DashboardSummaryWidgetsInnerBuilder b)]) = _$DashboardSummaryWidgetsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DashboardSummaryWidgetsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DashboardSummaryWidgetsInner> get serializer => _$DashboardSummaryWidgetsInnerSerializer();
}

class _$DashboardSummaryWidgetsInnerSerializer implements PrimitiveSerializer<DashboardSummaryWidgetsInner> {
  @override
  final Iterable<Type> types = const [DashboardSummaryWidgetsInner, _$DashboardSummaryWidgetsInner];

  @override
  final String wireName = r'DashboardSummaryWidgetsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DashboardSummaryWidgetsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.key != null) {
      yield r'key';
      yield serializers.serialize(
        object.key,
        specifiedType: const FullType(String),
      );
    }
    if (object.label != null) {
      yield r'label';
      yield serializers.serialize(
        object.label,
        specifiedType: const FullType(String),
      );
    }
    if (object.value != null) {
      yield r'value';
      yield serializers.serialize(
        object.value,
        specifiedType: const FullType(DashboardSummaryWidgetsInnerValue),
      );
    }
    if (object.trend != null) {
      yield r'trend';
      yield serializers.serialize(
        object.trend,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    DashboardSummaryWidgetsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required DashboardSummaryWidgetsInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'key':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.key = valueDes;
          break;
        case r'label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.label = valueDes;
          break;
        case r'value':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DashboardSummaryWidgetsInnerValue),
          ) as DashboardSummaryWidgetsInnerValue?;
          if (valueDes == null) continue;
          result.value.replace(valueDes);
          break;
        case r'trend':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.trend = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DashboardSummaryWidgetsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DashboardSummaryWidgetsInnerBuilder();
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


