import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for Guardian
void main() {
  final instance = GuardianBuilder();
  // TODO add properties to the builder and call build()

  group(Guardian, () {
    // String fullName
    test('to test the property `fullName`', () async {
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

    // String preferredLanguage
    test('to test the property `preferredLanguage`', () async {
      // TODO
    });

    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int id
    test('to test the property `id`', () async {
      // TODO
    });

    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int userId
    test('to test the property `userId`', () async {
      // TODO
    });

  });
}
