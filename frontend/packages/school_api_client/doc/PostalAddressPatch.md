# school_api_client.model.PostalAddressPatch

## Load the model package
```dart
import 'package:school_api_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**line1** | **String** |  | [optional] 
**line2** | **String** |  | [optional] 
**city** | **String** |  | [optional] 
**district** | **String** |  | [optional] 
**state** | **String** | A current ISO 3166-2:IN subdivision suffix (`^[A-Z]{2}$`; post-2023 codes such as CG, OD, TS, UK, DH), checked by the server against that list; empty string clears it. | [optional] 
**pinCode** | **String** | Six-digit PIN code (`^[1-9][0-9]{5}$`); empty string clears it. | [optional] 
**mapUrl** | **String** | An https URL; empty string clears it. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


