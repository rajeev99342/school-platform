import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for QuestionGenerationRequest
void main() {
  final instance = QuestionGenerationRequestBuilder();
  // TODO add properties to the builder and call build()

  group(QuestionGenerationRequest, () {
    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int resourceId
    test('to test the property `resourceId`', () async {
      // TODO
    });

    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int subjectId
    test('to test the property `subjectId`', () async {
      // TODO
    });

    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int targetSectionId
    test('to test the property `targetSectionId`', () async {
      // TODO
    });

    // String chapterLabel
    test('to test the property `chapterLabel`', () async {
      // TODO
    });

    // QuestionGenerationRequestQuestionCounts questionCounts
    test('to test the property `questionCounts`', () async {
      // TODO
    });

    // QuestionGenerationRequestDifficultyMix difficultyMix
    test('to test the property `difficultyMix`', () async {
      // TODO
    });

    // BuiltList<String> bloomLevels
    test('to test the property `bloomLevels`', () async {
      // TODO
    });

    // String language (default value: 'en')
    test('to test the property `language`', () async {
      // TODO
    });

    // int maxSourcePages
    test('to test the property `maxSourcePages`', () async {
      // TODO
    });

  });
}
