# school_api_client.model.QuestionGenerationRequest

## Load the model package
```dart
import 'package:school_api_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**resourceId** | **int** | Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership. | 
**subjectId** | **int** | Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership. | 
**targetSectionId** | **int** | Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership. | 
**chapterLabel** | **String** |  | [optional] 
**questionCounts** | [**QuestionGenerationRequestQuestionCounts**](QuestionGenerationRequestQuestionCounts.md) |  | 
**difficultyMix** | [**QuestionGenerationRequestDifficultyMix**](QuestionGenerationRequestDifficultyMix.md) |  | [optional] 
**bloomLevels** | **BuiltList&lt;String&gt;** |  | [optional] 
**language** | **String** |  | [optional] [default to 'en']
**maxSourcePages** | **int** |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


