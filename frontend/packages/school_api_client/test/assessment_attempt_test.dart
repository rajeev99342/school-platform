import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for AssessmentAttempt
void main() {
  final instance = AssessmentAttemptBuilder();
  // TODO add properties to the builder and call build()

  group(AssessmentAttempt, () {
    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int id
    test('to test the property `id`', () async {
      // TODO
    });

    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int assessmentId
    test('to test the property `assessmentId`', () async {
      // TODO
    });

    // String status
    test('to test the property `status`', () async {
      // TODO
    });

    // DateTime startedAt
    test('to test the property `startedAt`', () async {
      // TODO
    });

    // DateTime submittedAt
    test('to test the property `submittedAt`', () async {
      // TODO
    });

    // num score
    test('to test the property `score`', () async {
      // TODO
    });

  });
}
