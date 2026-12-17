import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for StudentProgressSubjectsInner
void main() {
  final instance = StudentProgressSubjectsInnerBuilder();
  // TODO add properties to the builder and call build()

  group(StudentProgressSubjectsInner, () {
    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int subjectId
    test('to test the property `subjectId`', () async {
      // TODO
    });

    // String subjectName
    test('to test the property `subjectName`', () async {
      // TODO
    });

    // num averageScorePercent
    test('to test the property `averageScorePercent`', () async {
      // TODO
    });

    // BuiltList<StudentProgressSubjectsInnerTopicsInner> topics
    test('to test the property `topics`', () async {
      // TODO
    });

  });
}
