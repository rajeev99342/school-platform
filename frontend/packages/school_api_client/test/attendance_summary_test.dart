import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for AttendanceSummary
void main() {
  final instance = AttendanceSummaryBuilder();
  // TODO add properties to the builder and call build()

  group(AttendanceSummary, () {
    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int studentId
    test('to test the property `studentId`', () async {
      // TODO
    });

    // int workingDays
    test('to test the property `workingDays`', () async {
      // TODO
    });

    // int presentDays
    test('to test the property `presentDays`', () async {
      // TODO
    });

    // int absentDays
    test('to test the property `absentDays`', () async {
      // TODO
    });

    // int excusedDays
    test('to test the property `excusedDays`', () async {
      // TODO
    });

    // num percentage
    test('to test the property `percentage`', () async {
      // TODO
    });

    // num threshold (default value: 75)
    test('to test the property `threshold`', () async {
      // TODO
    });

    // String riskStatus
    test('to test the property `riskStatus`', () async {
      // TODO
    });

  });
}
