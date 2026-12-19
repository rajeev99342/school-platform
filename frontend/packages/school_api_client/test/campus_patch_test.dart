import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for CampusPatch
void main() {
  final instance = CampusPatchBuilder();
  // TODO add properties to the builder and call build()

  group(CampusPatch, () {
    // The version last read. A stale value returns 409 VERSION_CONFLICT.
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

    // true makes this campus the default (it must be ACTIVE). false on the current default returns 409 CAMPUS_STATE_CONFLICT.
    // bool isDefault
    test('to test the property `isDefault`', () async {
      // TODO
    });

    // CampusStatus status
    test('to test the property `status`', () async {
      // TODO
    });

  });
}
