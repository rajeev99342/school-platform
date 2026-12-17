import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for Assignment
void main() {
  final instance = AssignmentBuilder();
  // TODO add properties to the builder and call build()

  group(Assignment, () {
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

    // DateTime assignedAt
    test('to test the property `assignedAt`', () async {
      // TODO
    });

    // DateTime dueAt
    test('to test the property `dueAt`', () async {
      // TODO
    });

    // num maxMarks
    test('to test the property `maxMarks`', () async {
      // TODO
    });

    // BuiltList<int> attachmentFileIds
    test('to test the property `attachmentFileIds`', () async {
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

    // AssignmentAllOfSubmissionSummary submissionSummary
    test('to test the property `submissionSummary`', () async {
      // TODO
    });

  });
}
