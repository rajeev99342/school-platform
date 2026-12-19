# school_api_client.model.SectionCreate

## Load the model package
```dart
import 'package:school_api_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**academicYearId** | **int** | A non-ARCHIVED year; immutable after creation. | 
**gradeLevelId** | **int** | An ACTIVE grade level; immutable after creation. | 
**campusId** | **int** | An ACTIVE campus. | 
**name** | **String** | Unique within the year and grade, case-insensitively (for example \"A\"). | 
**capacity** | **int** | Advisory seat count; omit for none. Enforced by enrollment later (M2-05). | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


