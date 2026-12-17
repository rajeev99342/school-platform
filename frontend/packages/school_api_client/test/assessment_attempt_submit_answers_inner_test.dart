import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for AssessmentAttemptSubmitAnswersInner
void main() {
  final instance = AssessmentAttemptSubmitAnswersInnerBuilder();
  // TODO add properties to the builder and call build()

  group(AssessmentAttemptSubmitAnswersInner, () {
    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int questionId
    test('to test the property `questionId`', () async {
      // TODO
    });

    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int selectedOptionId
    test('to test the property `selectedOptionId`', () async {
      // TODO
    });

    // String answerText
    test('to test the property `answerText`', () async {
      // TODO
    });

  });
}
