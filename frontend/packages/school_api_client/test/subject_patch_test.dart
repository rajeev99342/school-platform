import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for SubjectPatch
void main() {
  final instance = SubjectPatchBuilder();
  // TODO add properties to the builder and call build()

  group(SubjectPatch, () {
    // The version last read. A stale value returns 409 VERSION_CONFLICT.
    // int version
    test('to test the property `version`', () async {
      // TODO
    });

    // String name
    test('to test the property `name`', () async {
      // TODO
    });

    // Empty string clears it.
    // String description
    test('to test the property `description`', () async {
      // TODO
    });

    // SubjectStatus status
    test('to test the property `status`', () async {
      // TODO
    });

  });
}
