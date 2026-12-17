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

    // Stable machine-readable error code. Open set: clients must tolerate codes they do not know. Known codes include UNAUTHENTICATED, SCHOOL_CONTEXT_REQUIRED, SCHOOL_ACCESS_DENIED, PERMISSION_DENIED, ACCOUNT_INACTIVE and METHOD_NOT_ALLOWED.
    // String code
    test('to test the property `code`', () async {
      // TODO
    });

    // String traceId
    test('to test the property `traceId`', () async {
      // TODO
    });

    // BuiltList<ProblemFieldErrorsInner> fieldErrors
    test('to test the property `fieldErrors`', () async {
      // TODO
    });

  });
}
