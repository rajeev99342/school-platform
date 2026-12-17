import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for AttendanceBulkResult
void main() {
  final instance = AttendanceBulkResultBuilder();
  // TODO add properties to the builder and call build()

  group(AttendanceBulkResult, () {
    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int sessionId
    test('to test the property `sessionId`', () async {
      // TODO
    });

    // int savedCount
    test('to test the property `savedCount`', () async {
      // TODO
    });

    // int totalCount
    test('to test the property `totalCount`', () async {
      // TODO
    });

    // BuiltMap<String, int> statusCounts
    test('to test the property `statusCounts`', () async {
      // TODO
    });

  });
}
