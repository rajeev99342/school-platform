# school_api_client.model.CampusCreate

## Load the model package
```dart
import 'package:school_api_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**code** | **String** | Unique in the school (case-insensitively), immutable after creation, and reserved even after the campus is deactivated. | 
**name** | **String** |  | 
**address** | [**PostalAddress**](PostalAddress.md) |  | 
**isDefault** | **bool** | Make the new campus the default. The school's first campus is always the default. | [optional] [default to false]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


