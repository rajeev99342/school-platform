import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for SchoolProfile
void main() {
  final instance = SchoolProfileBuilder();
  // TODO add properties to the builder and call build()

  group(SchoolProfile, () {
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

    // String board
    test('to test the property `board`', () async {
      // TODO
    });

    // String timezone
    test('to test the property `timezone`', () async {
      // TODO
    });

    // String defaultLanguage
    test('to test the property `defaultLanguage`', () async {
      // TODO
    });

    // String status
    test('to test the property `status`', () async {
      // TODO
    });

  });
}
