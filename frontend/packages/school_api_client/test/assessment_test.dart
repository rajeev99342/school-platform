import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for Assessment
void main() {
  final instance = AssessmentBuilder();
  // TODO add properties to the builder and call build()

  group(Assessment, () {
    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int teachingAssignmentId
    test('to test the property `teachingAssignmentId`', () async {
      // TODO
    });

    // String title
    test('to test the property `title`', () async {
      // TODO
    });

    // String instructions
    test('to test the property `instructions`', () async {
      // TODO
    });

    // String assessmentType
    test('to test the property `assessmentType`', () async {
      // TODO
    });

    // DateTime startsAt
    test('to test the property `startsAt`', () async {
      // TODO
    });

    // DateTime endsAt
    test('to test the property `endsAt`', () async {
      // TODO
    });

    // int durationMinutes
    test('to test the property `durationMinutes`', () async {
      // TODO
    });

    // num totalMarks
    test('to test the property `totalMarks`', () async {
      // TODO
    });

    // BuiltList<int> questionIds
    test('to test the property `questionIds`', () async {
      // TODO
    });

    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int id
    test('to test the property `id`', () async {
      // TODO
    });

    // String status
    test('to test the property `status`', () async {
      // TODO
    });

    // DateTime publishedAt
    test('to test the property `publishedAt`', () async {
      // TODO
    });

  });
}
