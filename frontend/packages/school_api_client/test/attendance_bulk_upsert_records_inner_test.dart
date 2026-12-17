import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for AttendanceBulkUpsertRecordsInner
void main() {
  final instance = AttendanceBulkUpsertRecordsInnerBuilder();
  // TODO add properties to the builder and call build()

  group(AttendanceBulkUpsertRecordsInner, () {
    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int studentId
    test('to test the property `studentId`', () async {
      // TODO
    });

    // String status
    test('to test the property `status`', () async {
      // TODO
    });

    // String note
    test('to test the property `note`', () async {
      // TODO
    });

  });
}
