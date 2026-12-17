import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for StudentGuardianLinksGuardiansInner
void main() {
  final instance = StudentGuardianLinksGuardiansInnerBuilder();
  // TODO add properties to the builder and call build()

  group(StudentGuardianLinksGuardiansInner, () {
    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int guardianId
    test('to test the property `guardianId`', () async {
      // TODO
    });

    // String relationship
    test('to test the property `relationship`', () async {
      // TODO
    });

    // bool isPrimary
    test('to test the property `isPrimary`', () async {
      // TODO
    });

    // bool canReceiveAcademicUpdates
    test('to test the property `canReceiveAcademicUpdates`', () async {
      // TODO
    });

    // bool canReceiveFinancialUpdates
    test('to test the property `canReceiveFinancialUpdates`', () async {
      // TODO
    });

    // bool canPickUp
    test('to test the property `canPickUp`', () async {
      // TODO
    });

  });
}
