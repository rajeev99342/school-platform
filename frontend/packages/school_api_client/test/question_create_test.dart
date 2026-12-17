import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for QuestionCreate
void main() {
  //final instance = QuestionCreateBuilder();
  // TODO add properties to the builder and call build()

  group(QuestionCreate, () {
    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int subjectId
    test('to test the property `subjectId`', () async {
      // TODO
    });

    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int sourceResourceId
    test('to test the property `sourceResourceId`', () async {
      // TODO
    });

    // String questionType
    test('to test the property `questionType`', () async {
      // TODO
    });

    // String prompt
    test('to test the property `prompt`', () async {
      // TODO
    });

    // BuiltList<QuestionCreateOptionsInner> options
    test('to test the property `options`', () async {
      // TODO
    });

    // String expectedAnswer
    test('to test the property `expectedAnswer`', () async {
      // TODO
    });

    // String explanation
    test('to test the property `explanation`', () async {
      // TODO
    });

    // String difficulty
    test('to test the property `difficulty`', () async {
      // TODO
    });

    // String bloomLevel
    test('to test the property `bloomLevel`', () async {
      // TODO
    });

    // num marks
    test('to test the property `marks`', () async {
      // TODO
    });

  });
}
