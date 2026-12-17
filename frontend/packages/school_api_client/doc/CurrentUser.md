# school_api_client.model.CurrentUser

## Load the model package
```dart
import 'package:school_api_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**userId** | **int** | Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership. | 
**fullName** | **String** | users.display_name only; never taken from a school record. | [optional] 
**platformAdmin** | **bool** | UX only; platform admins have no memberships (Q-ROLE-2); server authorization never relies on it. | 
**memberships** | [**BuiltList&lt;Membership&gt;**](Membership.md) | Always present, possibly empty; only schools the caller can use right now (same rule as the X-School-Id check); sorted by school name then schoolId. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


