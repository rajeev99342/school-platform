import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for LeaveRequest
void main() {
  final instance = LeaveRequestBuilder();
  // TODO add properties to the builder and call build()

  group(LeaveRequest, () {
    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int studentId
    test('to test the property `studentId`', () async {
      // TODO
    });

    // Date startsOn
    test('to test the property `startsOn`', () async {
      // TODO
    });

    // Date endsOn
    test('to test the property `endsOn`', () async {
      // TODO
    });

    // String reason
    test('to test the property `reason`', () async {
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

    // DateTime reviewedAt
    test('to test the property `reviewedAt`', () async {
      // TODO
    });

    // String reviewerNote
    test('to test the property `reviewerNote`', () async {
      // TODO
    });

  });
}
