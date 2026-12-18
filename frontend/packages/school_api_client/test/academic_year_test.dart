import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for AcademicYear
void main() {
  final instance = AcademicYearBuilder();
  // TODO add properties to the builder and call build()

  group(AcademicYear, () {
    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int id
    test('to test the property `id`', () async {
      // TODO
    });

    // String name
    test('to test the property `name`', () async {
      // TODO
    });

    // Date startsOn
    test('to test the property `startsOn`', () async {
      // TODO
    });

    // Date endsOn
    test('to test the property `endsOn`', () async {
      // TODO
    });

    // At most one year per school is current; an ARCHIVED year never is.
    // bool isCurrent
    test('to test the property `isCurrent`', () async {
      // TODO
    });

    // AcademicYearStatus status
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
