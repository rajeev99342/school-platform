import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for Section
void main() {
  final instance = SectionBuilder();
  // TODO add properties to the builder and call build()

  group(Section, () {
    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int id
    test('to test the property `id`', () async {
      // TODO
    });

    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int academicYearId
    test('to test the property `academicYearId`', () async {
      // TODO
    });

    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int gradeLevelId
    test('to test the property `gradeLevelId`', () async {
      // TODO
    });

    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int campusId
    test('to test the property `campusId`', () async {
      // TODO
    });

    // String name
    test('to test the property `name`', () async {
      // TODO
    });

    // Advisory capacity; null or absent when not set.
    // int capacity
    test('to test the property `capacity`', () async {
      // TODO
    });

    // SectionStatus status
    test('to test the property `status`', () async {
      // TODO
    });

    // Optimistic-lock version. Send it back unchanged in the next PATCH or command.
    // int version
    test('to test the property `version`', () async {
      // TODO
    });

  });
}
