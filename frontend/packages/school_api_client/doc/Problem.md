# school_api_client.model.Problem

## Load the model package
```dart
import 'package:school_api_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**type** | **String** |  | 
**title** | **String** |  | 
**status** | **int** |  | 
**detail** | **String** |  | [optional] 
**instance** | **String** |  | [optional] 
**code** | **String** | Stable machine-readable error code. Open set: clients must tolerate codes they do not know. Known codes include UNAUTHENTICATED, SCHOOL_CONTEXT_REQUIRED, SCHOOL_ACCESS_DENIED, PERMISSION_DENIED, ACCOUNT_INACTIVE and METHOD_NOT_ALLOWED. | [optional] 
**traceId** | **String** |  | [optional] 
**fieldErrors** | [**BuiltList&lt;ProblemFieldErrorsInner&gt;**](ProblemFieldErrorsInner.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


