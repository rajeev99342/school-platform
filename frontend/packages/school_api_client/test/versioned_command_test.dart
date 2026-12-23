import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for VersionedCommand
void main() {
  final instance = VersionedCommandBuilder();
  // TODO add properties to the builder and call build()

  group(VersionedCommand, () {
    // The version last read. A stale value returns 409 VERSION_CONFLICT.
    // int version
    test('to test the property `version`', () async {
      // TODO
    });

  });
}
