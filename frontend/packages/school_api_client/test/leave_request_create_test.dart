import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for LeaveRequestCreate
void main() {
  //final instance = LeaveRequestCreateBuilder();
  // TODO add properties to the builder and call build()

  group(LeaveRequestCreate, () {
    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int studentId
    test('to test the property `studentId`', () async {
      // TODO
    });

    // Date startsOn
    test('to test the property `startsOn`', () async {
      // TODO
    });

    // Date endsOn
    test('to test the property `endsOn`', () async {
      // TODO
    });

    // String reason
    test('to test the property `reason`', () async {
      // TODO
    });

  });
}
