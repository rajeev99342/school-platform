import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for AcademicYearCreate
void main() {
  final instance = AcademicYearCreateBuilder();
  // TODO add properties to the builder and call build()

  group(AcademicYearCreate, () {
    // Unique in the school, case-insensitively (for example \"2026-27\").
    // String name
    test('to test the property `name`', () async {
      // TODO
    });

    // Date startsOn
    test('to test the property `startsOn`', () async {
      // TODO
    });

    // Must be after startsOn.
    // Date endsOn
    test('to test the property `endsOn`', () async {
      // TODO
    });

  });
}
