import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for SchoolProfile
void main() {
  final instance = SchoolProfileBuilder();
  // TODO add properties to the builder and call build()

  group(SchoolProfile, () {
    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int id
    test('to test the property `id`', () async {
      // TODO
    });

    // School code. Read-only in every PATCH. A new school starts with a temporary `TMP-` code; the Principal sets the permanent code once through finalizeSchoolCode (ADR-029). Schools created before M2-01a may keep a legacy code.
    // String code
    test('to test the property `code`', () async {
      // TODO
    });

    // When the permanent code was set through finalizeSchoolCode; null or absent while the code is temporary or legacy (ADR-029). Once set, the code never changes.
    // DateTime codeFinalizedAt
    test('to test the property `codeFinalizedAt`', () async {
      // TODO
    });

    // String name
    test('to test the property `name`', () async {
      // TODO
    });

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

    // String affiliationNumber
    test('to test the property `affiliationNumber`', () async {
      // TODO
    });

    // 11-digit UDISE+ code. Not unique across schools for now (Q-M2-2).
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

    // An email address whose domain contains a dot (server-checked).
    // String contactEmail
    test('to test the property `contactEmail`', () async {
      // TODO
    });

    // String website
    test('to test the property `website`', () async {
      // TODO
    });

    // Exact IANA region id, for example Asia/Kolkata.
    // String timezone
    test('to test the property `timezone`', () async {
      // TODO
    });

    // Always `en` in this version (owner decision; ADR-027).
    // String defaultLanguage
    test('to test the property `defaultLanguage`', () async {
      // TODO
    });

    // SchoolStatus status
    test('to test the property `status`', () async {
      // TODO
    });

    // Optimistic-lock version. Send it back unchanged in the next PATCH.
    // int version
    test('to test the property `version`', () async {
      // TODO
    });

  });
}
