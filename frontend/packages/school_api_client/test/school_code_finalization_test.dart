import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for SchoolCodeFinalization
void main() {
  final instance = SchoolCodeFinalizationBuilder();
  // TODO add properties to the builder and call build()

  group(SchoolCodeFinalization, () {
    // 4 to 20 upper-case letters, digits and hyphens, starting and ending with a letter or digit (server-checked, never trimmed or upper-cased). Also server-checked: no `--`, at least one letter, no `TMP-` prefix, and not a reserved word (ADMIN, PLATFORM, SYSTEM, SUPPORT, ROOT, API, TEST, DEMO, NULL, NONE). Unique across the platform, case-insensitively (409 DUPLICATE_CODE). Permanent once set.
    // String code
    test('to test the property `code`', () async {
      // TODO
    });

    // The school version last read (SchoolProfile.version). A stale value returns 409 VERSION_CONFLICT.
    // int version
    test('to test the property `version`', () async {
      // TODO
    });

  });
}
