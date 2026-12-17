import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for Announcement
void main() {
  final instance = AnnouncementBuilder();
  // TODO add properties to the builder and call build()

  group(Announcement, () {
    // String title
    test('to test the property `title`', () async {
      // TODO
    });

    // String body
    test('to test the property `body`', () async {
      // TODO
    });

    // String audienceType
    test('to test the property `audienceType`', () async {
      // TODO
    });

    // BuiltList<int> targetSectionIds
    test('to test the property `targetSectionIds`', () async {
      // TODO
    });

    // DateTime publishAt
    test('to test the property `publishAt`', () async {
      // TODO
    });

    // DateTime expiresAt
    test('to test the property `expiresAt`', () async {
      // TODO
    });

    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int id
    test('to test the property `id`', () async {
      // TODO
    });

    // String status
    test('to test the property `status`', () async {
      // TODO
    });

  });
}
