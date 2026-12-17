import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for Staff
void main() {
  final instance = StaffBuilder();
  // TODO add properties to the builder and call build()

  group(Staff, () {
    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int campusId
    test('to test the property `campusId`', () async {
      // TODO
    });

    // String employeeNumber
    test('to test the property `employeeNumber`', () async {
      // TODO
    });

    // String firstName
    test('to test the property `firstName`', () async {
      // TODO
    });

    // String lastName
    test('to test the property `lastName`', () async {
      // TODO
    });

    // String designation
    test('to test the property `designation`', () async {
      // TODO
    });

    // String email
    test('to test the property `email`', () async {
      // TODO
    });

    // String phone
    test('to test the property `phone`', () async {
      // TODO
    });

    // bool inviteUser (default value: true)
    test('to test the property `inviteUser`', () async {
      // TODO
    });

    // BuiltList<String> roleCodes
    test('to test the property `roleCodes`', () async {
      // TODO
    });

    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int id
    test('to test the property `id`', () async {
      // TODO
    });

    // String employmentStatus
    test('to test the property `employmentStatus`', () async {
      // TODO
    });

  });
}
