# school_api_client.model.SchoolProfile

## Load the model package
```dart
import 'package:school_api_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **int** | Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership. | 
**code** | **String** | School code. Read-only in every PATCH. A new school starts with a temporary `TMP-` code; the Principal sets the permanent code once through finalizeSchoolCode (ADR-029). Schools created before M2-01a may keep a legacy code. | 
**codeFinalizedAt** | [**DateTime**](DateTime.md) | When the permanent code was set through finalizeSchoolCode; null or absent while the code is temporary or legacy (ADR-029). Once set, the code never changes. | [optional] 
**name** | **String** |  | 
**shortName** | **String** |  | [optional] 
**board** | [**SchoolBoard**](SchoolBoard.md) |  | 
**managementType** | [**SchoolManagementType**](SchoolManagementType.md) |  | [optional] 
**affiliationNumber** | **String** |  | [optional] 
**udiseCode** | **String** | 11-digit UDISE+ code. Not unique across schools for now (Q-M2-2). | [optional] 
**establishedYear** | **int** | 1800 or later and at most the current year (server-checked); the schema maximum 2100 is the database bound. | [optional] 
**mediumOfInstruction** | **String** |  | [optional] 
**contactPhone** | **String** | E.164, for example +919876543210. | [optional] 
**contactEmail** | **String** | An email address whose domain contains a dot (server-checked). | [optional] 
**website** | **String** |  | [optional] 
**timezone** | **String** | Exact IANA region id, for example Asia/Kolkata. | 
**defaultLanguage** | **String** | Always `en` in this version (owner decision; ADR-027). | 
**status** | [**SchoolStatus**](SchoolStatus.md) |  | 
**version** | **int** | Optimistic-lock version. Send it back unchanged in the next PATCH. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


