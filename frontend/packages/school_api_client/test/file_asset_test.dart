import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for FileAsset
void main() {
  final instance = FileAssetBuilder();
  // TODO add properties to the builder and call build()

  group(FileAsset, () {
    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int id
    test('to test the property `id`', () async {
      // TODO
    });

    // String filename
    test('to test the property `filename`', () async {
      // TODO
    });

    // String mimeType
    test('to test the property `mimeType`', () async {
      // TODO
    });

    // int sizeBytes
    test('to test the property `sizeBytes`', () async {
      // TODO
    });

    // String scanStatus
    test('to test the property `scanStatus`', () async {
      // TODO
    });

    // String status
    test('to test the property `status`', () async {
      // TODO
    });

  });
}
