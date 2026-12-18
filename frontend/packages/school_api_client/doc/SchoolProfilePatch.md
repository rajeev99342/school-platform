# school_api_client.model.SchoolProfilePatch

## Load the model package
```dart
import 'package:school_api_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**version** | **int** | The version last read. A stale value returns 409 VERSION_CONFLICT. | 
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

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


