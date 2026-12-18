import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for GradeLevelCreate
void main() {
  final instance = GradeLevelCreateBuilder();
  // TODO add properties to the builder and call build()

  group(GradeLevelCreate, () {
    // Upper case, unique in the school (case-insensitively), immutable after creation and reserved even after the grade is deactivated.
    // String code
    test('to test the property `code`', () async {
      // TODO
    });

    // String name
    test('to test the property `name`', () async {
      // TODO
    });

    // Sort position; unique in the school.
    // int displayOrder
    test('to test the property `displayOrder`', () async {
      // TODO
    });

  });
}
