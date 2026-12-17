import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for GradeLevel
void main() {
  final instance = GradeLevelBuilder();
  // TODO add properties to the builder and call build()

  group(GradeLevel, () {
    // String code
    test('to test the property `code`', () async {
      // TODO
    });

    // String name
    test('to test the property `name`', () async {
      // TODO
    });

    // int displayOrder
    test('to test the property `displayOrder`', () async {
      // TODO
    });

    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int id
    test('to test the property `id`', () async {
      // TODO
    });

  });
}
