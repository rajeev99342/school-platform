import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for SubjectCreate
void main() {
  final instance = SubjectCreateBuilder();
  // TODO add properties to the builder and call build()

  group(SubjectCreate, () {
    // Upper case, unique in the school (case-insensitively), immutable after creation and reserved even after the subject is deactivated.
    // String code
    test('to test the property `code`', () async {
      // TODO
    });

    // String name
    test('to test the property `name`', () async {
      // TODO
    });

    // Optional; omit for none.
    // String description
    test('to test the property `description`', () async {
      // TODO
    });

  });
}
