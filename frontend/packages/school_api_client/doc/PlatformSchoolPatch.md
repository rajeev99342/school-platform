# school_api_client.model.PlatformSchoolPatch

## Load the model package
```dart
import 'package:school_api_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**version** | **int** | The school version last read (PlatformSchool.profile.version). A stale value returns 409 VERSION_CONFLICT. | 
**name** | **String** |  | [optional] 
**shortName** | **String** | Empty string clears it. | [optional] 
**board** | [**SchoolBoard**](SchoolBoard.md) |  | [optional] 
**managementType** | [**SchoolManagementType**](SchoolManagementType.md) |  | [optional] 
**affiliationNumber** | **String** | Empty string clears it. | [optional] 
**udiseCode** | **String** | Exactly 11 digits (`^[0-9]{11}$`); empty string clears it. | [optional] 
**establishedYear** | **int** | 1800 or later and at most the current year (server-checked); the schema maximum 2100 is the database bound. | [optional] 
**mediumOfInstruction** | **String** | Empty string clears it. | [optional] 
**contactPhone** | **String** | E.164 (`^[+][1-9][0-9]{7,14}$`); empty string clears it. | [optional] 
**contactEmail** | **String** | An email address whose domain contains a dot (`^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$`, server-checked); empty string clears it. | [optional] 
**website** | **String** | An http or https URL; empty string clears it. | [optional] 
**timezone** | **String** | Exact IANA region id, for example Asia/Kolkata. Offsets and offset-style ids (+05:30, UTC+5, GMT+5) and ids that differ only in case are refused. | [optional] 
**status** | [**SchoolStatus**](SchoolStatus.md) | ACTIVE or SUSPENDED; requires SCHOOL_STATUS_CHANGE. CLOSED, or any status change of a CLOSED school, returns 409 SCHOOL_STATE_CONFLICT. | [optional] 
**statusReason** | **String** | Optional reason for a status change, stored as the SCHOOL_STATUS_CHANGED audit reason and never returned. Ignored when the status does not change. Never trimmed; a whitespace-only value returns 400 VALIDATION_FAILED. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


