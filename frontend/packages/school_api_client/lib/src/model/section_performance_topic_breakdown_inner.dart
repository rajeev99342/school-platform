//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'section_performance_topic_breakdown_inner.g.dart';

/// SectionPerformanceTopicBreakdownInner
///
/// Properties:
/// * [topic] 
/// * [averageScorePercent] 
/// * [studentsBelowThreshold] 
@BuiltValue()
abstract class SectionPerformanceTopicBreakdownInner implements Built<SectionPerformanceTopicBreakdownInner, SectionPerformanceTopicBreakdownInnerBuilder> {
  @BuiltValueField(wireName: r'topic')
  String? get topic;

  @BuiltValueField(wireName: r'averageScorePercent')
  num? get averageScorePercent;

  @BuiltValueField(wireName: r'studentsBelowThreshold')
  int? get studentsBelowThreshold;

  SectionPerformanceTopicBreakdownInner._();

  factory SectionPerformanceTopicBreakdownInner([void updates(SectionPerformanceTopicBreakdownInnerBuilder b)]) = _$SectionPerformanceTopicBreakdownInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SectionPerformanceTopicBreakdownInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SectionPerformanceTopicBreakdownInner> get serializer => _$SectionPerformanceTopicBreakdownInnerSerializer();
}

class _$SectionPerformanceTopicBreakdownInnerSerializer implements PrimitiveSerializer<SectionPerformanceTopicBreakdownInner> {
  @override
  final Iterable<Type> types = const [SectionPerformanceTopicBreakdownInner, _$SectionPerformanceTopicBreakdownInner];

  @override
  final String wireName = r'SectionPerformanceTopicBreakdownInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SectionPerformanceTopicBreakdownInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.topic != null) {
      yield r'topic';
      yield serializers.serialize(
        object.topic,
        specifiedType: const FullType(String),
      );
    }
    if (object.averageScorePercent != null) {
      yield r'averageScorePercent';
      yield serializers.serialize(
        object.averageScorePercent,
        specifiedType: const FullType(num),
      );
    }
    if (object.studentsBelowThreshold != null) {
      yield r'studentsBelowThreshold';
      yield serializers.serialize(
        object.studentsBelowThreshold,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    SectionPerformanceTopicBreakdownInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SectionPerformanceTopicBreakdownInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'topic':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.topic = valueDes;
          break;
        case r'averageScorePercent':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.averageScorePercent = valueDes;
          break;
        case r'studentsBelowThreshold':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.studentsBelowThreshold = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SectionPerformanceTopicBreakdownInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SectionPerformanceTopicBreakdownInnerBuilder();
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


