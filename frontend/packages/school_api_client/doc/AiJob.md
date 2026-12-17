# school_api_client.model.AiJob

## Load the model package
```dart
import 'package:school_api_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **int** | Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership. | [optional] 
**jobType** | **String** |  | [optional] 
**status** | **String** |  | [optional] 
**progressPercent** | **int** |  | [optional] 
**candidateQuestions** | [**BuiltList&lt;AiJobCandidateQuestionsInner&gt;**](AiJobCandidateQuestionsInner.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


