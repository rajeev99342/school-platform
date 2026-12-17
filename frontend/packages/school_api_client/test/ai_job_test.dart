import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for AiJob
void main() {
  final instance = AiJobBuilder();
  // TODO add properties to the builder and call build()

  group(AiJob, () {
    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int id
    test('to test the property `id`', () async {
      // TODO
    });

    // String jobType
    test('to test the property `jobType`', () async {
      // TODO
    });

    // String status
    test('to test the property `status`', () async {
      // TODO
    });

    // int progressPercent
    test('to test the property `progressPercent`', () async {
      // TODO
    });

    // BuiltList<AiJobCandidateQuestionsInner> candidateQuestions
    test('to test the property `candidateQuestions`', () async {
      // TODO
    });

  });
}
