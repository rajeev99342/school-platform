# school_api_client.model.PostalAddress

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
**state** | **String** | A current ISO 3166-2:IN subdivision code without the `IN-` prefix, for example KA for Karnataka or DL for Delhi. Post-2023 codes apply (for example CG, OD, TS, UK, DH); the server checks the value against that list and returns 400 VALIDATION_FAILED for any other code. | [optional] 
**pinCode** | **String** | Six-digit Indian PIN code. | [optional] 
**mapUrl** | **String** | An https link to a map location. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


