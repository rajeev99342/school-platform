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
**code** | **String** | Stable machine-readable error code. Open set: clients must tolerate codes they do not know. Known codes include UNAUTHENTICATED, SCHOOL_CONTEXT_REQUIRED, SCHOOL_ACCESS_DENIED, PERMISSION_DENIED, ACCOUNT_INACTIVE, METHOD_NOT_ALLOWED, VALIDATION_FAILED, INVALID_REQUEST, DUPLICATE_CODE, VERSION_CONFLICT, NOT_FOUND, CAMPUS_STATE_CONFLICT, SCHOOL_STATE_CONFLICT (ADR-028), SCHOOL_CODE_STATE_CONFLICT (ADR-029), DUPLICATE_NAME, DUPLICATE_DISPLAY_ORDER, ACADEMIC_YEAR_OVERLAP, ACADEMIC_YEAR_STATE_CONFLICT, SECTION_STATE_CONFLICT (ADR-030) and UNSUPPORTED_MEDIA_TYPE (ADR-027). | [optional] 
**traceId** | **String** |  | [optional] 
**fieldErrors** | [**BuiltList&lt;ProblemFieldErrorsInner&gt;**](ProblemFieldErrorsInner.md) | Present with VALIDATION_FAILED (one entry per invalid field), DUPLICATE_CODE (an entry for `code`), DUPLICATE_NAME (`name`), DUPLICATE_DISPLAY_ORDER (`displayOrder`), ACADEMIC_YEAR_OVERLAP (`startsOn` and `endsOn`) and SECTION_STATE_CONFLICT when a referenced year, grade or campus is not usable (`academicYearId`, `gradeLevelId` or `campusId`); absent otherwise. `field` is the JSON property path in the request body, dot-separated for nested objects (for example `address.pinCode`). `message` is human-readable English and not stable; clients key on `field`. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


