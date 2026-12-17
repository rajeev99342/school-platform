import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for TeachingAssignment
void main() {
  final instance = TeachingAssignmentBuilder();
  // TODO add properties to the builder and call build()

  group(TeachingAssignment, () {
    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int id
    test('to test the property `id`', () async {
      // TODO
    });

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

    // String sectionName
    test('to test the property `sectionName`', () async {
      // TODO
    });

    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int subjectId
    test('to test the property `subjectId`', () async {
      // TODO
    });

    // String subjectName
    test('to test the property `subjectName`', () async {
      // TODO
    });

    // bool isClassTeacher
    test('to test the property `isClassTeacher`', () async {
      // TODO
    });

  });
}
