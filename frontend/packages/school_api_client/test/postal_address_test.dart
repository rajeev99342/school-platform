import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for PostalAddress
void main() {
  final instance = PostalAddressBuilder();
  // TODO add properties to the builder and call build()

  group(PostalAddress, () {
    // String line1
    test('to test the property `line1`', () async {
      // TODO
    });

    // String line2
    test('to test the property `line2`', () async {
      // TODO
    });

    // String city
    test('to test the property `city`', () async {
      // TODO
    });

    // String district
    test('to test the property `district`', () async {
      // TODO
    });

    // A current ISO 3166-2:IN subdivision code without the `IN-` prefix, for example KA for Karnataka or DL for Delhi. Post-2023 codes apply (for example CG, OD, TS, UK, DH); the server checks the value against that list and returns 400 VALIDATION_FAILED for any other code.
    // String state
    test('to test the property `state`', () async {
      // TODO
    });

    // Six-digit Indian PIN code.
    // String pinCode
    test('to test the property `pinCode`', () async {
      // TODO
    });

    // An https link to a map location.
    // String mapUrl
    test('to test the property `mapUrl`', () async {
      // TODO
    });

  });
}
