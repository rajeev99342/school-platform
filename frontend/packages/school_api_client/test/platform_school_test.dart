import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for PlatformSchool
void main() {
  final instance = PlatformSchoolBuilder();
  // TODO add properties to the builder and call build()

  group(PlatformSchool, () {
    // SchoolProfile profile
    test('to test the property `profile`', () async {
      // TODO
    });

    // The school's default campus; null or absent when the school has no campus (possible only for schools created before M2-01a). Its `version` is the one to send to updatePlatformSchoolDefaultCampus.
    // Campus defaultCampus
    test('to test the property `defaultCampus`', () async {
      // TODO
    });

    // When the school was created.
    // DateTime createdAt
    test('to test the property `createdAt`', () async {
      // TODO
    });

  });
}
