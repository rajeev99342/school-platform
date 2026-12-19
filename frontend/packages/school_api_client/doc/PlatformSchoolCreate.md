# school_api_client.model.PlatformSchoolCreate

## Load the model package
```dart
import 'package:school_api_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **String** |  | 
**shortName** | **String** |  | 
**board** | [**SchoolBoard**](SchoolBoard.md) | CBSE when omitted. | [optional] [default to SchoolBoard.CBSE]
**managementType** | [**SchoolManagementType**](SchoolManagementType.md) |  | [optional] 
**affiliationNumber** | **String** |  | [optional] 
**udiseCode** | **String** | Exactly 11 digits (`^[0-9]{11}$`). Not unique across schools for now (Q-M2-2). | [optional] 
**establishedYear** | **int** | 1800 or later and at most the current year (server-checked); the schema maximum 2100 is the database bound. | [optional] 
**mediumOfInstruction** | **String** |  | [optional] 
**contactPhone** | **String** | E.164, for example +919876543210. | 
**contactEmail** | **String** | An email address whose domain contains a dot (`^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$`, server-checked). | [optional] 
**website** | **String** | An http or https URL. | [optional] 
**timezone** | **String** | Exact IANA region id; Asia/Kolkata when omitted. Offsets and offset-style ids (+05:30, UTC+5, GMT+5) and ids that differ only in case are refused. | [optional] [default to 'Asia/Kolkata']
**address** | [**PostalAddress**](PostalAddress.md) | Address of the default campus. line1, city, state and pinCode are required here (400 VALIDATION_FAILED with fieldErrors such as `address.line1` when missing); line2, district and mapUrl are optional. As in CampusCreate, omit a field to leave it unset; an empty string returns 400 VALIDATION_FAILED. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


