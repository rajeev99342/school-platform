import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';

// tests for SectionPerformance
void main() {
  final instance = SectionPerformanceBuilder();
  // TODO add properties to the builder and call build()

  group(SectionPerformance, () {
    // Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
    // int sectionId
    test('to test the property `sectionId`', () async {
      // TODO
    });

    // int studentCount
    test('to test the property `studentCount`', () async {
      // TODO
    });

    // num averageScorePercent
    test('to test the property `averageScorePercent`', () async {
      // TODO
    });

    // BuiltList<SectionPerformanceTopicBreakdownInner> topicBreakdown
    test('to test the property `topicBreakdown`', () async {
      // TODO
    });

    // DateTime generatedAt
    test('to test the property `generatedAt`', () async {
      // TODO
    });

  });
}
