# school_api_client.model.AcademicYear

## Load the model package
```dart
import 'package:school_api_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **int** | Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership. | 
**name** | **String** |  | 
**startsOn** | [**Date**](Date.md) |  | 
**endsOn** | [**Date**](Date.md) |  | 
**isCurrent** | **bool** | At most one year per school is current; an ARCHIVED year never is. | 
**status** | [**AcademicYearStatus**](AcademicYearStatus.md) |  | 
**version** | **int** | Optimistic-lock version. Send it back unchanged in the next PATCH or command. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


