# school_api_client.model.Membership

## Load the model package
```dart
import 'package:school_api_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**schoolId** | **String** |  | 
**schoolName** | **String** |  | 
**roles** | **BuiltList&lt;String&gt;** | System role codes, e.g. SCHOOL_ADMIN, TEACHER; informational for UX, never authorization. | 
**status** | **String** | Membership status; /me returns only ACTIVE memberships. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


