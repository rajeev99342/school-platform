import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for AssignmentSubmission
void main() {
  final instance = AssignmentSubmissionBuilder();
  // TODO add properties to the builder and call build()

  group(AssignmentSubmission, () {
    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int id
    test('to test the property `id`', () async {
      // TODO
    });

    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int assignmentId
    test('to test the property `assignmentId`', () async {
      // TODO
    });

    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int studentId
    test('to test the property `studentId`', () async {
      // TODO
    });

    // String status
    test('to test the property `status`', () async {
      // TODO
    });

    // DateTime submittedAt
    test('to test the property `submittedAt`', () async {
      // TODO
    });

    // num marksAwarded
    test('to test the property `marksAwarded`', () async {
      // TODO
    });

    // String teacherFeedback
    test('to test the property `teacherFeedback`', () async {
      // TODO
    });

  });
}
