//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'submission_review.g.dart';

/// SubmissionReview
///
/// Properties:
/// * [marksAwarded] 
/// * [teacherFeedback] 
@BuiltValue()
abstract class SubmissionReview implements Built<SubmissionReview, SubmissionReviewBuilder> {
  @BuiltValueField(wireName: r'marksAwarded')
  num get marksAwarded;

  @BuiltValueField(wireName: r'teacherFeedback')
  String? get teacherFeedback;

  SubmissionReview._();

  factory SubmissionReview([void updates(SubmissionReviewBuilder b)]) = _$SubmissionReview;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SubmissionReviewBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SubmissionReview> get serializer => _$SubmissionReviewSerializer();
}

class _$SubmissionReviewSerializer implements PrimitiveSerializer<SubmissionReview> {
  @override
  final Iterable<Type> types = const [SubmissionReview, _$SubmissionReview];

  @override
  final String wireName = r'SubmissionReview';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SubmissionReview object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'marksAwarded';
    yield serializers.serialize(
      object.marksAwarded,
      specifiedType: const FullType(num),
    );
    if (object.teacherFeedback != null) {
      yield r'teacherFeedback';
      yield serializers.serialize(
        object.teacherFeedback,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    SubmissionReview object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SubmissionReviewBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'marksAwarded':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.marksAwarded = valueDes;
          break;
        case r'teacherFeedback':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.teacherFeedback = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SubmissionReview deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SubmissionReviewBuilder();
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


