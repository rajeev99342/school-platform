import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for StudentCreate
void main() {
  //final instance = StudentCreateBuilder();
  // TODO add properties to the builder and call build()

  group(StudentCreate, () {
    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int campusId
    test('to test the property `campusId`', () async {
      // TODO
    });

    // String admissionNumber
    test('to test the property `admissionNumber`', () async {
      // TODO
    });

    // String firstName
    test('to test the property `firstName`', () async {
      // TODO
    });

    // String middleName
    test('to test the property `middleName`', () async {
      // TODO
    });

    // String lastName
    test('to test the property `lastName`', () async {
      // TODO
    });

    // Date dateOfBirth
    test('to test the property `dateOfBirth`', () async {
      // TODO
    });

    // String gender
    test('to test the property `gender`', () async {
      // TODO
    });

    // Date admissionDate
    test('to test the property `admissionDate`', () async {
      // TODO
    });

    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int sectionId
    test('to test the property `sectionId`', () async {
      // TODO
    });

    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int academicYearId
    test('to test the property `academicYearId`', () async {
      // TODO
    });

    // BuiltList<int> guardianIds
    test('to test the property `guardianIds`', () async {
      // TODO
    });

  });
}
