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

    // users.display_name only; never taken from a school record.
    // String fullName
    test('to test the property `fullName`', () async {
      // TODO
    });

    // UX only; platform admins have no memberships (Q-ROLE-2); server authorization never relies on it.
    // bool platformAdmin
    test('to test the property `platformAdmin`', () async {
      // TODO
    });

    // Always present, possibly empty; only schools the caller can use right now (same rule as the X-School-Id check); sorted by school name then schoolId.
    // BuiltList<Membership> memberships
    test('to test the property `memberships`', () async {
      // TODO
    });

  });
}
