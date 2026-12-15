//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'student_progress_subjects_inner_topics_inner.g.dart';

/// StudentProgressSubjectsInnerTopicsInner
///
/// Properties:
/// * [topic] 
/// * [scorePercent] 
/// * [sampleCount] 
/// * [confidenceLabel] 
@BuiltValue()
abstract class StudentProgressSubjectsInnerTopicsInner implements Built<StudentProgressSubjectsInnerTopicsInner, StudentProgressSubjectsInnerTopicsInnerBuilder> {
  @BuiltValueField(wireName: r'topic')
  String? get topic;

  @BuiltValueField(wireName: r'scorePercent')
  num? get scorePercent;

  @BuiltValueField(wireName: r'sampleCount')
  int? get sampleCount;

  @BuiltValueField(wireName: r'confidenceLabel')
  StudentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum? get confidenceLabel;
  // enum confidenceLabelEnum {  LOW_SAMPLE,  INDICATIVE,  STABLE,  };

  StudentProgressSubjectsInnerTopicsInner._();

  factory StudentProgressSubjectsInnerTopicsInner([void updates(StudentProgressSubjectsInnerTopicsInnerBuilder b)]) = _$StudentProgressSubjectsInnerTopicsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(StudentProgressSubjectsInnerTopicsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<StudentProgressSubjectsInnerTopicsInner> get serializer => _$StudentProgressSubjectsInnerTopicsInnerSerializer();
}

class _$StudentProgressSubjectsInnerTopicsInnerSerializer implements PrimitiveSerializer<StudentProgressSubjectsInnerTopicsInner> {
  @override
  final Iterable<Type> types = const [StudentProgressSubjectsInnerTopicsInner, _$StudentProgressSubjectsInnerTopicsInner];

  @override
  final String wireName = r'StudentProgressSubjectsInnerTopicsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    StudentProgressSubjectsInnerTopicsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.topic != null) {
      yield r'topic';
      yield serializers.serialize(
        object.topic,
        specifiedType: const FullType(String),
      );
    }
    if (object.scorePercent != null) {
      yield r'scorePercent';
      yield serializers.serialize(
        object.scorePercent,
        specifiedType: const FullType(num),
      );
    }
    if (object.sampleCount != null) {
      yield r'sampleCount';
      yield serializers.serialize(
        object.sampleCount,
        specifiedType: const FullType(int),
      );
    }
    if (object.confidenceLabel != null) {
      yield r'confidenceLabel';
      yield serializers.serialize(
        object.confidenceLabel,
        specifiedType: const FullType(StudentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    StudentProgressSubjectsInnerTopicsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required StudentProgressSubjectsInnerTopicsInnerBuilder result,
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
        case r'scorePercent':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.scorePercent = valueDes;
          break;
        case r'sampleCount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.sampleCount = valueDes;
          break;
        case r'confidenceLabel':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(StudentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum),
          ) as StudentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum?;
          if (valueDes == null) continue;
          result.confidenceLabel = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  StudentProgressSubjectsInnerTopicsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = StudentProgressSubjectsInnerTopicsInnerBuilder();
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


class StudentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'LOW_SAMPLE')
  static const StudentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum LOW_SAMPLE = _$studentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum_LOW_SAMPLE;
  @BuiltValueEnumConst(wireName: r'INDICATIVE')
  static const StudentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum INDICATIVE = _$studentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum_INDICATIVE;
  @BuiltValueEnumConst(wireName: r'STABLE')
  static const StudentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum STABLE = _$studentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum_STABLE;

  static Serializer<StudentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum> get serializer => _$studentProgressSubjectsInnerTopicsInnerConfidenceLabelEnumSerializer;

  const StudentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum._(String name): super(name);

  static BuiltSet<StudentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum> get values => _$studentProgressSubjectsInnerTopicsInnerConfidenceLabelEnumValues;
  static StudentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum valueOf(String name) => _$studentProgressSubjectsInnerTopicsInnerConfidenceLabelEnumValueOf(name);
}

