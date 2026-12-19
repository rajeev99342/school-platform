# school_api_client.model.CampusPatch

## Load the model package
```dart
import 'package:school_api_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**version** | **int** | The version last read. A stale value returns 409 VERSION_CONFLICT. | 
**name** | **String** |  | [optional] 
**address** | [**PostalAddressPatch**](PostalAddressPatch.md) |  | [optional] 
**isDefault** | **bool** | true makes this campus the default (it must be ACTIVE). false on the current default returns 409 CAMPUS_STATE_CONFLICT. | [optional] 
**status** | [**CampusStatus**](CampusStatus.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


