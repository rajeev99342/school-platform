# school_api_client.model.AttendanceSummary

## Load the model package
```dart
import 'package:school_api_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**studentId** | **int** | Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership. | [optional] 
**workingDays** | **int** |  | [optional] 
**presentDays** | **int** |  | [optional] 
**absentDays** | **int** |  | [optional] 
**excusedDays** | **int** |  | [optional] 
**percentage** | **num** |  | [optional] 
**threshold** | **num** |  | [optional] [default to 75]
**riskStatus** | **String** |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


