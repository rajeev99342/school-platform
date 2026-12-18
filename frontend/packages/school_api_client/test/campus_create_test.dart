import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for CampusCreate
void main() {
  final instance = CampusCreateBuilder();
  // TODO add properties to the builder and call build()

  group(CampusCreate, () {
    // Unique in the school (case-insensitively), immutable after creation, and reserved even after the campus is deactivated.
    // String code
    test('to test the property `code`', () async {
      // TODO
    });

    // String name
    test('to test the property `name`', () async {
      // TODO
    });

    // PostalAddress address
    test('to test the property `address`', () async {
      // TODO
    });

    // Make the new campus the default. The school's first campus is always the default.
    // bool isDefault (default value: false)
    test('to test the property `isDefault`', () async {
      // TODO
    });

  });
}
