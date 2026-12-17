import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for FileUploadIntent
void main() {
  final instance = FileUploadIntentBuilder();
  // TODO add properties to the builder and call build()

  group(FileUploadIntent, () {
    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int fileId
    test('to test the property `fileId`', () async {
      // TODO
    });

    // String uploadUrl
    test('to test the property `uploadUrl`', () async {
      // TODO
    });

    // String httpMethod
    test('to test the property `httpMethod`', () async {
      // TODO
    });

    // BuiltMap<String, String> requiredHeaders
    test('to test the property `requiredHeaders`', () async {
      // TODO
    });

    // DateTime expiresAt
    test('to test the property `expiresAt`', () async {
      // TODO
    });

  });
}
