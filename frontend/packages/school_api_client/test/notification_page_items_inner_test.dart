import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for NotificationPageItemsInner
void main() {
  final instance = NotificationPageItemsInnerBuilder();
  // TODO add properties to the builder and call build()

  group(NotificationPageItemsInner, () {
    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int id
    test('to test the property `id`', () async {
      // TODO
    });

    // String title
    test('to test the property `title`', () async {
      // TODO
    });

    // String body
    test('to test the property `body`', () async {
      // TODO
    });

    // String deepLink
    test('to test the property `deepLink`', () async {
      // TODO
    });

    // DateTime createdAt
    test('to test the property `createdAt`', () async {
      // TODO
    });

    // DateTime readAt
    test('to test the property `readAt`', () async {
      // TODO
    });

  });
}
