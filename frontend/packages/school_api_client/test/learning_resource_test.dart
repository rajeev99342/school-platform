import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for LearningResource
void main() {
  final instance = LearningResourceBuilder();
  // TODO add properties to the builder and call build()

  group(LearningResource, () {
    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int academicYearId
    test('to test the property `academicYearId`', () async {
      // TODO
    });

    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int subjectId
    test('to test the property `subjectId`', () async {
      // TODO
    });

    // String title
    test('to test the property `title`', () async {
      // TODO
    });

    // String description
    test('to test the property `description`', () async {
      // TODO
    });

    // String resourceType
    test('to test the property `resourceType`', () async {
      // TODO
    });

    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int fileId
    test('to test the property `fileId`', () async {
      // TODO
    });

    // String externalUrl
    test('to test the property `externalUrl`', () async {
      // TODO
    });

    // String chapterLabel
    test('to test the property `chapterLabel`', () async {
      // TODO
    });

    // BuiltList<int> targetSectionIds
    test('to test the property `targetSectionIds`', () async {
      // TODO
    });

    // bool publishNow (default value: false)
    test('to test the property `publishNow`', () async {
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

    // String uploadedBy
    test('to test the property `uploadedBy`', () async {
      // TODO
    });

    // DateTime createdAt
    test('to test the property `createdAt`', () async {
      // TODO
    });

  });
}
