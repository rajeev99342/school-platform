import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for Membership
void main() {
  final instance = MembershipBuilder();
  // TODO add properties to the builder and call build()

  group(Membership, () {
    // String schoolId
    test('to test the property `schoolId`', () async {
      // TODO
    });

    // String schoolName
    test('to test the property `schoolName`', () async {
      // TODO
    });

    // System role codes, e.g. SCHOOL_ADMIN, TEACHER; informational for UX, never authorization.
    // BuiltList<String> roles
    test('to test the property `roles`', () async {
      // TODO
    });

    // Membership status; /me returns only ACTIVE memberships.
    // String status
    test('to test the property `status`', () async {
      // TODO
    });

  });
}
