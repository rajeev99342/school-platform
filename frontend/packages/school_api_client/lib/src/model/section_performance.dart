//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:school_api_client/src/model/section_performance_topic_breakdown_inner.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'section_performance.g.dart';

/// SectionPerformance
///
/// Properties:
/// * [sectionId] - Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
/// * [studentCount] 
/// * [averageScorePercent] 
/// * [topicBreakdown] 
/// * [generatedAt] 
@BuiltValue()
abstract class SectionPerformance implements Built<SectionPerformance, SectionPerformanceBuilder> {
  /// Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
  @BuiltValueField(wireName: r'sectionId')
  int? get sectionId;

  @BuiltValueField(wireName: r'studentCount')
  int? get studentCount;

  @BuiltValueField(wireName: r'averageScorePercent')
  num? get averageScorePercent;

  @BuiltValueField(wireName: r'topicBreakdown')
  BuiltList<SectionPerformanceTopicBreakdownInner>? get topicBreakdown;

  @BuiltValueField(wireName: r'generatedAt')
  DateTime? get generatedAt;

  SectionPerformance._();

  factory SectionPerformance([void updates(SectionPerformanceBuilder b)]) = _$SectionPerformance;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SectionPerformanceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SectionPerformance> get serializer => _$SectionPerformanceSerializer();
}

class _$SectionPerformanceSerializer implements PrimitiveSerializer<SectionPerformance> {
  @override
  final Iterable<Type> types = const [SectionPerformance, _$SectionPerformance];

  @override
  final String wireName = r'SectionPerformance';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SectionPerformance object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.sectionId != null) {
      yield r'sectionId';
      yield serializers.serialize(
        object.sectionId,
        specifiedType: const FullType(int),
      );
    }
    if (object.studentCount != null) {
      yield r'studentCount';
      yield serializers.serialize(
        object.studentCount,
        specifiedType: const FullType(int),
      );
    }
    if (object.averageScorePercent != null) {
      yield r'averageScorePercent';
      yield serializers.serialize(
        object.averageScorePercent,
        specifiedType: const FullType(num),
      );
    }
    if (object.topicBreakdown != null) {
      yield r'topicBreakdown';
      yield serializers.serialize(
        object.topicBreakdown,
        specifiedType: const FullType(BuiltList, [FullType(SectionPerformanceTopicBreakdownInner)]),
      );
    }
    if (object.generatedAt != null) {
      yield r'generatedAt';
      yield serializers.serialize(
        object.generatedAt,
        specifiedType: const FullType(DateTime),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    SectionPerformance object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SectionPerformanceBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'sectionId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.sectionId = valueDes;
          break;
        case r'studentCount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.studentCount = valueDes;
          break;
        case r'averageScorePercent':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.averageScorePercent = valueDes;
          break;
        case r'topicBreakdown':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(SectionPerformanceTopicBreakdownInner)]),
          ) as BuiltList<SectionPerformanceTopicBreakdownInner>?;
          if (valueDes == null) continue;
          result.topicBreakdown.replace(valueDes);
          break;
        case r'generatedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.generatedAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SectionPerformance deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SectionPerformanceBuilder();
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


