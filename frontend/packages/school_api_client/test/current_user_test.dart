import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for CurrentUser
void main() {
  final instance = CurrentUserBuilder();
  // TODO add properties to the builder and call build()

  group(CurrentUser, () {
    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int userId
    test('to test the property `userId`', () async {
      // TODO
    });

    // String fullName
    test('to test the property `fullName`', () async {
      // TODO
    });

    // String email
    test('to test the property `email`', () async {
      // TODO
    });

    // E.164 phone number.
    // String phone
    test('to test the property `phone`', () async {
      // TODO
    });

    // BuiltList<Membership> memberships
    test('to test the property `memberships`', () async {
      // TODO
    });

  });
}
