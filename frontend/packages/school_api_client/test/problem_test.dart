import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for Problem
void main() {
  final instance = ProblemBuilder();
  // TODO add properties to the builder and call build()

  group(Problem, () {
    // String type
    test('to test the property `type`', () async {
      // TODO
    });

    // String title
    test('to test the property `title`', () async {
      // TODO
    });

    // int status
    test('to test the property `status`', () async {
      // TODO
    });

    // String detail
    test('to test the property `detail`', () async {
      // TODO
    });

    // String instance
    test('to test the property `instance`', () async {
      // TODO
    });

    // Stable machine-readable error code. Open set: clients must tolerate codes they do not know. Known codes include UNAUTHENTICATED, SCHOOL_CONTEXT_REQUIRED, SCHOOL_ACCESS_DENIED, PERMISSION_DENIED, ACCOUNT_INACTIVE, METHOD_NOT_ALLOWED, VALIDATION_FAILED, INVALID_REQUEST, DUPLICATE_CODE, VERSION_CONFLICT, NOT_FOUND, CAMPUS_STATE_CONFLICT, SCHOOL_STATE_CONFLICT (ADR-028), SCHOOL_CODE_STATE_CONFLICT (ADR-029), DUPLICATE_NAME, DUPLICATE_DISPLAY_ORDER, ACADEMIC_YEAR_OVERLAP, ACADEMIC_YEAR_STATE_CONFLICT, SECTION_STATE_CONFLICT (ADR-030) and UNSUPPORTED_MEDIA_TYPE (ADR-027).
    // String code
    test('to test the property `code`', () async {
      // TODO
    });

    // String traceId
    test('to test the property `traceId`', () async {
      // TODO
    });

    // Present with VALIDATION_FAILED (one entry per invalid field), DUPLICATE_CODE (an entry for `code`), DUPLICATE_NAME (`name`), DUPLICATE_DISPLAY_ORDER (`displayOrder`), ACADEMIC_YEAR_OVERLAP (`startsOn` and `endsOn`) and SECTION_STATE_CONFLICT when a referenced year, grade or campus is not usable (`academicYearId`, `gradeLevelId` or `campusId`); absent otherwise. `field` is the JSON property path in the request body, dot-separated for nested objects (for example `address.pinCode`). `message` is human-readable English and not stable; clients key on `field`.
    // BuiltList<ProblemFieldErrorsInner> fieldErrors
    test('to test the property `fieldErrors`', () async {
      // TODO
    });

  });
}
