import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for SchoolProfilePatch
void main() {
  final instance = SchoolProfilePatchBuilder();
  // TODO add properties to the builder and call build()

  group(SchoolProfilePatch, () {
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
    // String shortName
    test('to test the property `shortName`', () async {
      // TODO
    });

    // SchoolBoard board
    test('to test the property `board`', () async {
      // TODO
    });

    // SchoolManagementType managementType
    test('to test the property `managementType`', () async {
      // TODO
    });

    // Empty string clears it.
    // String affiliationNumber
    test('to test the property `affiliationNumber`', () async {
      // TODO
    });

    // Exactly 11 digits (`^[0-9]{11}$`); empty string clears it.
    // String udiseCode
    test('to test the property `udiseCode`', () async {
      // TODO
    });

    // 1800 or later and at most the current year (server-checked); the schema maximum 2100 is the database bound.
    // int establishedYear
    test('to test the property `establishedYear`', () async {
      // TODO
    });

    // Empty string clears it.
    // String mediumOfInstruction
    test('to test the property `mediumOfInstruction`', () async {
      // TODO
    });

    // E.164 (`^[+][1-9][0-9]{7,14}$`); empty string clears it.
    // String contactPhone
    test('to test the property `contactPhone`', () async {
      // TODO
    });

    // An email address whose domain contains a dot (`^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$`, server-checked); empty string clears it.
    // String contactEmail
    test('to test the property `contactEmail`', () async {
      // TODO
    });

    // An http or https URL; empty string clears it.
    // String website
    test('to test the property `website`', () async {
      // TODO
    });

    // Exact IANA region id, for example Asia/Kolkata. Offsets and offset-style ids (+05:30, UTC+5, GMT+5) and ids that differ only in case are refused.
    // String timezone
    test('to test the property `timezone`', () async {
      // TODO
    });

  });
}
