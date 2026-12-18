# school_api_client.model.SchoolCodeFinalization

## Load the model package
```dart
import 'package:school_api_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**code** | **String** | 4 to 20 upper-case letters, digits and hyphens, starting and ending with a letter or digit (server-checked, never trimmed or upper-cased). Also server-checked: no `--`, at least one letter, no `TMP-` prefix, and not a reserved word (ADMIN, PLATFORM, SYSTEM, SUPPORT, ROOT, API, TEST, DEMO, NULL, NONE). Unique across the platform, case-insensitively (409 DUPLICATE_CODE). Permanent once set. | 
**version** | **int** | The school version last read (SchoolProfile.version). A stale value returns 409 VERSION_CONFLICT. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


