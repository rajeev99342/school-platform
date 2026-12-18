# school_api_client.model.SectionPatch

## Load the model package
```dart
import 'package:school_api_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**version** | **int** | The version last read. A stale value returns 409 VERSION_CONFLICT. | 
**name** | **String** |  | [optional] 
**capacity** | **int** | 1..200 sets the advisory capacity; 0 clears it. | [optional] 
**campusId** | **int** | Move the section to another ACTIVE campus of the school. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


