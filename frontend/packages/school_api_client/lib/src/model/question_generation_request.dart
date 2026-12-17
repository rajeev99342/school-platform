//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:school_api_client/src/model/question_generation_request_question_counts.dart';
import 'package:school_api_client/src/model/question_generation_request_difficulty_mix.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'question_generation_request.g.dart';

/// QuestionGenerationRequest
///
/// Properties:
/// * [resourceId] - Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
/// * [subjectId] - Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
/// * [targetSectionId] - Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
/// * [chapterLabel] 
/// * [questionCounts] 
/// * [difficultyMix] 
/// * [bloomLevels] 
/// * [language] 
/// * [maxSourcePages] 
@BuiltValue()
abstract class QuestionGenerationRequest implements Built<QuestionGenerationRequest, QuestionGenerationRequestBuilder> {
  /// Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
  @BuiltValueField(wireName: r'resourceId')
  int get resourceId;

  /// Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
  @BuiltValueField(wireName: r'subjectId')
  int get subjectId;

  /// Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
  @BuiltValueField(wireName: r'targetSectionId')
  int get targetSectionId;

  @BuiltValueField(wireName: r'chapterLabel')
  String? get chapterLabel;

  @BuiltValueField(wireName: r'questionCounts')
  QuestionGenerationRequestQuestionCounts get questionCounts;

  @BuiltValueField(wireName: r'difficultyMix')
  QuestionGenerationRequestDifficultyMix? get difficultyMix;

  @BuiltValueField(wireName: r'bloomLevels')
  BuiltList<String>? get bloomLevels;

  @BuiltValueField(wireName: r'language')
  String? get language;

  @BuiltValueField(wireName: r'maxSourcePages')
  int? get maxSourcePages;

  QuestionGenerationRequest._();

  factory QuestionGenerationRequest([void updates(QuestionGenerationRequestBuilder b)]) = _$QuestionGenerationRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(QuestionGenerationRequestBuilder b) => b
      ..language = 'en';

  @BuiltValueSerializer(custom: true)
  static Serializer<QuestionGenerationRequest> get serializer => _$QuestionGenerationRequestSerializer();
}

class _$QuestionGenerationRequestSerializer implements PrimitiveSerializer<QuestionGenerationRequest> {
  @override
  final Iterable<Type> types = const [QuestionGenerationRequest, _$QuestionGenerationRequest];

  @override
  final String wireName = r'QuestionGenerationRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    QuestionGenerationRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'resourceId';
    yield serializers.serialize(
      object.resourceId,
      specifiedType: const FullType(int),
    );
    yield r'subjectId';
    yield serializers.serialize(
      object.subjectId,
      specifiedType: const FullType(int),
    );
    yield r'targetSectionId';
    yield serializers.serialize(
      object.targetSectionId,
      specifiedType: const FullType(int),
    );
    if (object.chapterLabel != null) {
      yield r'chapterLabel';
      yield serializers.serialize(
        object.chapterLabel,
        specifiedType: const FullType(String),
      );
    }
    yield r'questionCounts';
    yield serializers.serialize(
      object.questionCounts,
      specifiedType: const FullType(QuestionGenerationRequestQuestionCounts),
    );
    if (object.difficultyMix != null) {
      yield r'difficultyMix';
      yield serializers.serialize(
        object.difficultyMix,
        specifiedType: const FullType(QuestionGenerationRequestDifficultyMix),
      );
    }
    if (object.bloomLevels != null) {
      yield r'bloomLevels';
      yield serializers.serialize(
        object.bloomLevels,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.language != null) {
      yield r'language';
      yield serializers.serialize(
        object.language,
        specifiedType: const FullType(String),
      );
    }
    if (object.maxSourcePages != null) {
      yield r'maxSourcePages';
      yield serializers.serialize(
        object.maxSourcePages,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    QuestionGenerationRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required QuestionGenerationRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'resourceId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.resourceId = valueDes;
          break;
        case r'subjectId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.subjectId = valueDes;
          break;
        case r'targetSectionId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.targetSectionId = valueDes;
          break;
        case r'chapterLabel':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.chapterLabel = valueDes;
          break;
        case r'questionCounts':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(QuestionGenerationRequestQuestionCounts),
          ) as QuestionGenerationRequestQuestionCounts;
          result.questionCounts.replace(valueDes);
          break;
        case r'difficultyMix':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(QuestionGenerationRequestDifficultyMix),
          ) as QuestionGenerationRequestDifficultyMix?;
          if (valueDes == null) continue;
          result.difficultyMix.replace(valueDes);
          break;
        case r'bloomLevels':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.bloomLevels.replace(valueDes);
          break;
        case r'language':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.language = valueDes;
          break;
        case r'maxSourcePages':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.maxSourcePages = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  QuestionGenerationRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = QuestionGenerationRequestBuilder();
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


