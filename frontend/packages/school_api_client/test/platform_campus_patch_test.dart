import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for PlatformCampusPatch
void main() {
  final instance = PlatformCampusPatchBuilder();
  // TODO add properties to the builder and call build()

  group(PlatformCampusPatch, () {
    // The campus version last read (PlatformSchool.defaultCampus.version). A stale value returns 409 VERSION_CONFLICT.
    // int version
    test('to test the property `version`', () async {
      // TODO
    });

    // String name
    test('to test the property `name`', () async {
      // TODO
    });

    // PostalAddressPatch address
    test('to test the property `address`', () async {
      // TODO
    });

  });
}
