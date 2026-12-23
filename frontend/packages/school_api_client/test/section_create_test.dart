import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for SectionCreate
void main() {
  final instance = SectionCreateBuilder();
  // TODO add properties to the builder and call build()

  group(SectionCreate, () {
    // A non-ARCHIVED year; immutable after creation.
    // int academicYearId
    test('to test the property `academicYearId`', () async {
      // TODO
    });

    // An ACTIVE grade level; immutable after creation.
    // int gradeLevelId
    test('to test the property `gradeLevelId`', () async {
      // TODO
    });

    // An ACTIVE campus.
    // int campusId
    test('to test the property `campusId`', () async {
      // TODO
    });

    // Unique within the year and grade, case-insensitively (for example \"A\").
    // String name
    test('to test the property `name`', () async {
      // TODO
    });

    // Advisory seat count; omit for none. Enforced by enrollment later (M2-05).
    // int capacity
    test('to test the property `capacity`', () async {
      // TODO
    });

  });
}
