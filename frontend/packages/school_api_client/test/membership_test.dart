import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for Membership
void main() {
  final instance = MembershipBuilder();
  // TODO add properties to the builder and call build()

  group(Membership, () {
    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int schoolId
    test('to test the property `schoolId`', () async {
      // TODO
    });

    // String schoolName
    test('to test the property `schoolName`', () async {
      // TODO
    });

    // Known role codes in catalogue order; informational for UX only; clients ignore unknown codes.
    // BuiltList<String> roles
    test('to test the property `roles`', () async {
      // TODO
    });

    // Always ACTIVE in /me.
    // String status
    test('to test the property `status`', () async {
      // TODO
    });

  });
}
