import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for PlatformSchoolCreate
void main() {
  final instance = PlatformSchoolCreateBuilder();
  // TODO add properties to the builder and call build()

  group(PlatformSchoolCreate, () {
    // String name
    test('to test the property `name`', () async {
      // TODO
    });

    // String shortName
    test('to test the property `shortName`', () async {
      // TODO
    });

    // CBSE when omitted.
    // SchoolBoard board (default value: SchoolBoard.CBSE)
    test('to test the property `board`', () async {
      // TODO
    });

    // SchoolManagementType managementType
    test('to test the property `managementType`', () async {
      // TODO
    });

    // String affiliationNumber
    test('to test the property `affiliationNumber`', () async {
      // TODO
    });

    // Exactly 11 digits (`^[0-9]{11}$`). Not unique across schools for now (Q-M2-2).
    // String udiseCode
    test('to test the property `udiseCode`', () async {
      // TODO
    });

    // 1800 or later and at most the current year (server-checked); the schema maximum 2100 is the database bound.
    // int establishedYear
    test('to test the property `establishedYear`', () async {
      // TODO
    });

    // String mediumOfInstruction
    test('to test the property `mediumOfInstruction`', () async {
      // TODO
    });

    // E.164, for example +919876543210.
    // String contactPhone
    test('to test the property `contactPhone`', () async {
      // TODO
    });

    // An email address whose domain contains a dot (`^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$`, server-checked).
    // String contactEmail
    test('to test the property `contactEmail`', () async {
      // TODO
    });

    // An http or https URL.
    // String website
    test('to test the property `website`', () async {
      // TODO
    });

    // Exact IANA region id; Asia/Kolkata when omitted. Offsets and offset-style ids (+05:30, UTC+5, GMT+5) and ids that differ only in case are refused.
    // String timezone (default value: 'Asia/Kolkata')
    test('to test the property `timezone`', () async {
      // TODO
    });

    // Address of the default campus. line1, city, state and pinCode are required here (400 VALIDATION_FAILED with fieldErrors such as `address.line1` when missing); line2, district and mapUrl are optional. As in CampusCreate, omit a field to leave it unset; an empty string returns 400 VALIDATION_FAILED.
    // PostalAddress address
    test('to test the property `address`', () async {
      // TODO
    });

  });
}
