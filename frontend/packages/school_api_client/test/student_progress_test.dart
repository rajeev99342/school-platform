import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for StudentProgress
void main() {
  final instance = StudentProgressBuilder();
  // TODO add properties to the builder and call build()

  group(StudentProgress, () {
    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int studentId
    test('to test the property `studentId`', () async {
      // TODO
    });

    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int academicYearId
    test('to test the property `academicYearId`', () async {
      // TODO
    });

    // BuiltList<StudentProgressSubjectsInner> subjects
    test('to test the property `subjects`', () async {
      // TODO
    });

  });
}
