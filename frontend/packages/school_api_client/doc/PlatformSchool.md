# school_api_client.model.PlatformSchool

## Load the model package
```dart
import 'package:school_api_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**profile** | [**SchoolProfile**](SchoolProfile.md) |  | 
**defaultCampus** | [**Campus**](Campus.md) | The school's default campus; null or absent when the school has no campus (possible only for schools created before M2-01a). Its `version` is the one to send to updatePlatformSchoolDefaultCampus. | [optional] 
**createdAt** | [**DateTime**](DateTime.md) | When the school was created. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


