import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for Subject
void main() {
  final instance = SubjectBuilder();
  // TODO add properties to the builder and call build()

  group(Subject, () {
    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int id
    test('to test the property `id`', () async {
      // TODO
    });

    // String code
    test('to test the property `code`', () async {
      // TODO
    });

    // String name
    test('to test the property `name`', () async {
      // TODO
    });

    // Null or absent when not set.
    // String description
    test('to test the property `description`', () async {
      // TODO
    });

    // SubjectStatus status
    test('to test the property `status`', () async {
      // TODO
    });

    // Derived; true exactly when status is ACTIVE. Kept for compatibility.
    // bool isActive
    test('to test the property `isActive`', () async {
      // TODO
    });

    // Optimistic-lock version. Send it back unchanged in the next PATCH.
    // int version
    test('to test the property `version`', () async {
      // TODO
    });

  });
}
