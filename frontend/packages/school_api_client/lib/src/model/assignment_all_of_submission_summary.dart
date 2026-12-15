//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'assignment_all_of_submission_summary.g.dart';

/// AssignmentAllOfSubmissionSummary
///
/// Properties:
/// * [submitted] 
/// * [pending] 
@BuiltValue()
abstract class AssignmentAllOfSubmissionSummary implements Built<AssignmentAllOfSubmissionSummary, AssignmentAllOfSubmissionSummaryBuilder> {
  @BuiltValueField(wireName: r'submitted')
  int? get submitted;

  @BuiltValueField(wireName: r'pending')
  int? get pending;

  AssignmentAllOfSubmissionSummary._();

  factory AssignmentAllOfSubmissionSummary([void updates(AssignmentAllOfSubmissionSummaryBuilder b)]) = _$AssignmentAllOfSubmissionSummary;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AssignmentAllOfSubmissionSummaryBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AssignmentAllOfSubmissionSummary> get serializer => _$AssignmentAllOfSubmissionSummarySerializer();
}

class _$AssignmentAllOfSubmissionSummarySerializer implements PrimitiveSerializer<AssignmentAllOfSubmissionSummary> {
  @override
  final Iterable<Type> types = const [AssignmentAllOfSubmissionSummary, _$AssignmentAllOfSubmissionSummary];

  @override
  final String wireName = r'AssignmentAllOfSubmissionSummary';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AssignmentAllOfSubmissionSummary object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.submitted != null) {
      yield r'submitted';
      yield serializers.serialize(
        object.submitted,
        specifiedType: const FullType(int),
      );
    }
    if (object.pending != null) {
      yield r'pending';
      yield serializers.serialize(
        object.pending,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    AssignmentAllOfSubmissionSummary object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AssignmentAllOfSubmissionSummaryBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'submitted':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.submitted = valueDes;
          break;
        case r'pending':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.pending = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AssignmentAllOfSubmissionSummary deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AssignmentAllOfSubmissionSummaryBuilder();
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


