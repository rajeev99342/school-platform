import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for SectionPatch
void main() {
  final instance = SectionPatchBuilder();
  // TODO add properties to the builder and call build()

  group(SectionPatch, () {
    // The version last read. A stale value returns 409 VERSION_CONFLICT.
    // int version
    test('to test the property `version`', () async {
      // TODO
    });

    // String name
    test('to test the property `name`', () async {
      // TODO
    });

    // 1..200 sets the advisory capacity; 0 clears it.
    // int capacity
    test('to test the property `capacity`', () async {
      // TODO
    });

    // Move the section to another ACTIVE campus of the school.
    // int campusId
    test('to test the property `campusId`', () async {
      // TODO
    });

  });
}
