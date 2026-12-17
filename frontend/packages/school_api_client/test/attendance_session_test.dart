import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for AttendanceSession
void main() {
  final instance = AttendanceSessionBuilder();
  // TODO add properties to the builder and call build()

  group(AttendanceSession, () {
    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int academicYearId
    test('to test the property `academicYearId`', () async {
      // TODO
    });

    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int sectionId
    test('to test the property `sectionId`', () async {
      // TODO
    });

    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int teachingAssignmentId
    test('to test the property `teachingAssignmentId`', () async {
      // TODO
    });

    // Date attendanceDate
    test('to test the property `attendanceDate`', () async {
      // TODO
    });

    // String periodLabel (default value: 'DAILY')
    test('to test the property `periodLabel`', () async {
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

    // int totalStudents
    test('to test the property `totalStudents`', () async {
      // TODO
    });

    // int presentCount
    test('to test the property `presentCount`', () async {
      // TODO
    });

    // int absentCount
    test('to test the property `absentCount`', () async {
      // TODO
    });

    // DateTime finalizedAt
    test('to test the property `finalizedAt`', () async {
      // TODO
    });

  });
}
