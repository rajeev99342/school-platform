# school_api_client.api.DefaultApi

## Load the API package
```dart
import 'package:school_api_client/api.dart';
```

All URIs are relative to *http://localhost:8080/api/v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**completeFileUpload**](DefaultApi.md#completefileupload) | **POST** /files/{fileId}/complete | Confirm upload and initiate malware/content checks
[**createAcademicYear**](DefaultApi.md#createacademicyear) | **POST** /academic-years | Create an academic year
[**createAnnouncement**](DefaultApi.md#createannouncement) | **POST** /announcements | Create a school or section announcement
[**createAssessment**](DefaultApi.md#createassessment) | **POST** /assessments | Create a draft assessment from approved question-bank items
[**createAssignment**](DefaultApi.md#createassignment) | **POST** /assignments | Create an assignment for an assigned class and subject
[**createAttendanceSession**](DefaultApi.md#createattendancesession) | **POST** /attendance/sessions | Open a draft attendance session
[**createCampus**](DefaultApi.md#createcampus) | **POST** /campuses | Create a campus
[**createFileUploadIntent**](DefaultApi.md#createfileuploadintent) | **POST** /files/upload-intents | Create a short-lived signed upload URL for an allowed file
[**createGradeLevel**](DefaultApi.md#creategradelevel) | **POST** /grade-levels | Create a grade level
[**createGuardian**](DefaultApi.md#createguardian) | **POST** /guardians | Create guardian contact record
[**createLearningResource**](DefaultApi.md#createlearningresource) | **POST** /resources | Create a resource referencing an uploaded file or approved URL
[**createLeaveRequest**](DefaultApi.md#createleaverequest) | **POST** /leave-requests | Parent or authorized student requests leave
[**createQuestionBankItem**](DefaultApi.md#createquestionbankitem) | **POST** /question-bank | Create a teacher-authored question-bank item
[**createQuestionGenerationJob**](DefaultApi.md#createquestiongenerationjob) | **POST** /ai/question-generation-jobs | Queue AI question generation from a teacher-approved resource
[**createSection**](DefaultApi.md#createsection) | **POST** /sections | Create a class section
[**createStaff**](DefaultApi.md#createstaff) | **POST** /staff | Create staff profile and optional user invitation
[**createStudent**](DefaultApi.md#createstudent) | **POST** /students | Register a student
[**createSubject**](DefaultApi.md#createsubject) | **POST** /subjects | Create a subject
[**createTeachingAssignment**](DefaultApi.md#createteachingassignment) | **POST** /teaching-assignments | Assign a teacher to a section and subject
[**decideLeaveRequest**](DefaultApi.md#decideleaverequest) | **POST** /leave-requests/{leaveRequestId}/decision | Approve or reject a leave request
[**enrollStudent**](DefaultApi.md#enrollstudent) | **POST** /student-enrollments | Enroll or promote a student into a section for an academic year
[**finalizeAttendance**](DefaultApi.md#finalizeattendance) | **POST** /attendance/sessions/{sessionId}/finalize | Finalize a teacher-reviewed attendance session
[**getAiJob**](DefaultApi.md#getaijob) | **GET** /ai/jobs/{jobId} | Get AI job progress and generated draft candidates
[**getCurrentUser**](DefaultApi.md#getcurrentuser) | **GET** /me | Get authenticated user and active school memberships
[**getDashboard**](DefaultApi.md#getdashboard) | **GET** /dashboard | Get role-aware dashboard summary
[**getSchoolProfile**](DefaultApi.md#getschoolprofile) | **GET** /school/profile | Get school profile and settings visible to the current user
[**getSectionPerformance**](DefaultApi.md#getsectionperformance) | **GET** /analytics/sections/{sectionId}/performance | Get section-level assessment and topic performance aggregates
[**getStudent**](DefaultApi.md#getstudent) | **GET** /students/{studentId} | Get student profile and current enrollment
[**getStudentAttendanceSummary**](DefaultApi.md#getstudentattendancesummary) | **GET** /students/{studentId}/attendance-summary | Get attendance percentage and date-wise history
[**getStudentProgress**](DefaultApi.md#getstudentprogress) | **GET** /analytics/students/{studentId}/progress | Get student subject and topic progress from reviewed assessment data
[**listAcademicYears**](DefaultApi.md#listacademicyears) | **GET** /academic-years | List academic years
[**listAnnouncements**](DefaultApi.md#listannouncements) | **GET** /announcements | List announcements visible to the authenticated user
[**listAssessments**](DefaultApi.md#listassessments) | **GET** /assessments | List assessments visible to the current user
[**listAssignmentSubmissions**](DefaultApi.md#listassignmentsubmissions) | **GET** /assignments/{assignmentId}/submissions | Teacher views submissions for an assignment; students see only their own
[**listAssignments**](DefaultApi.md#listassignments) | **GET** /assignments | List assignments visible to the current user
[**listAttendanceSessions**](DefaultApi.md#listattendancesessions) | **GET** /attendance/sessions | List attendance sessions by date and section
[**listCampuses**](DefaultApi.md#listcampuses) | **GET** /campuses | List school campuses
[**listGradeLevels**](DefaultApi.md#listgradelevels) | **GET** /grade-levels | List configured grades
[**listLearningResources**](DefaultApi.md#listlearningresources) | **GET** /resources | List published learning resources visible to the user
[**listLeaveRequests**](DefaultApi.md#listleaverequests) | **GET** /leave-requests | List leave requests visible to the current user or authorized staff
[**listMyTeachingAssignments**](DefaultApi.md#listmyteachingassignments) | **GET** /me/teaching-assignments | Get teaching assignments for the current teacher
[**listNotifications**](DefaultApi.md#listnotifications) | **GET** /notifications | Get current user&#39;s notification inbox
[**listQuestionBankItems**](DefaultApi.md#listquestionbankitems) | **GET** /question-bank | Search approved and draft question-bank items
[**listQuestionGenerationJobs**](DefaultApi.md#listquestiongenerationjobs) | **GET** /ai/question-generation-jobs | List AI generation jobs requested by the current teacher
[**listSectionStudents**](DefaultApi.md#listsectionstudents) | **GET** /sections/{sectionId}/students | List active students in a section for teacher workflows
[**listSections**](DefaultApi.md#listsections) | **GET** /sections | List sections, optionally by grade or campus
[**listStaff**](DefaultApi.md#liststaff) | **GET** /staff | Search staff members
[**listStudentGuardians**](DefaultApi.md#liststudentguardians) | **GET** /students/{studentId}/guardians | List guardians linked to a student; visible only to authorized staff and linked guardians
[**listStudents**](DefaultApi.md#liststudents) | **GET** /students | Search and list students
[**listSubjects**](DefaultApi.md#listsubjects) | **GET** /subjects | List subjects
[**listTeachingAssignments**](DefaultApi.md#listteachingassignments) | **GET** /teaching-assignments | List school teaching assignments
[**markNotificationRead**](DefaultApi.md#marknotificationread) | **POST** /notifications/{notificationId}/read | Mark one notification as read
[**publishAssessment**](DefaultApi.md#publishassessment) | **POST** /assessments/{assessmentId}/publish | Publish and schedule an assessment
[**registerDevice**](DefaultApi.md#registerdevice) | **POST** /devices | Register an FCM device token for the authenticated user
[**replaceStudentGuardians**](DefaultApi.md#replacestudentguardians) | **PUT** /students/{studentId}/guardians | Replace guardian links and communication permissions
[**reviewAiGeneratedQuestions**](DefaultApi.md#reviewaigeneratedquestions) | **POST** /ai/jobs/{jobId}/review | Approve, edit or reject generated question candidates
[**reviewAssignmentSubmission**](DefaultApi.md#reviewassignmentsubmission) | **POST** /assignments/{assignmentId}/submissions/{submissionId}/review | Teacher grades and provides feedback on a submission
[**revokeDevice**](DefaultApi.md#revokedevice) | **DELETE** /devices | Revoke the current device token
[**startAssessmentAttempt**](DefaultApi.md#startassessmentattempt) | **POST** /assessments/{assessmentId}/attempts | Start an assessment attempt for the authenticated student
[**submitAssessmentAttempt**](DefaultApi.md#submitassessmentattempt) | **POST** /assessment-attempts/{attemptId}/submit | Submit answers and finalize a student assessment attempt
[**submitAssignment**](DefaultApi.md#submitassignment) | **POST** /assignments/{assignmentId}/submissions | Submit or resubmit assignment work as the authenticated student
[**updateQuestionBankItem**](DefaultApi.md#updatequestionbankitem) | **PATCH** /question-bank/{questionId} | Edit a question-bank item owned by the school
[**updateSchoolProfile**](DefaultApi.md#updateschoolprofile) | **PATCH** /school/profile | Update school profile and configurable policy settings
[**updateStudent**](DefaultApi.md#updatestudent) | **PATCH** /students/{studentId} | Update editable student profile fields
[**upsertAttendanceRecords**](DefaultApi.md#upsertattendancerecords) | **PUT** /attendance/sessions/{sessionId}/records | Bulk save attendance records; safe to retry with the same idempotency key


# **completeFileUpload**
> FileAsset completeFileUpload(xSchoolId, fileId)

Confirm upload and initiate malware/content checks

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final String fileId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.completeFileUpload(xSchoolId, fileId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->completeFileUpload: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **fileId** | **String**|  | 

### Return type

[**FileAsset**](FileAsset.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createAcademicYear**
> AcademicYear createAcademicYear(xSchoolId, academicYearCreate)

Create an academic year

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final AcademicYearCreate academicYearCreate = ; // AcademicYearCreate | 

try {
    final response = api.createAcademicYear(xSchoolId, academicYearCreate);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->createAcademicYear: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **academicYearCreate** | [**AcademicYearCreate**](AcademicYearCreate.md)|  | 

### Return type

[**AcademicYear**](AcademicYear.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createAnnouncement**
> Announcement createAnnouncement(xSchoolId, announcementCreate)

Create a school or section announcement

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final AnnouncementCreate announcementCreate = ; // AnnouncementCreate | 

try {
    final response = api.createAnnouncement(xSchoolId, announcementCreate);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->createAnnouncement: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **announcementCreate** | [**AnnouncementCreate**](AnnouncementCreate.md)|  | 

### Return type

[**Announcement**](Announcement.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createAssessment**
> Assessment createAssessment(xSchoolId, assessmentCreate)

Create a draft assessment from approved question-bank items

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final AssessmentCreate assessmentCreate = ; // AssessmentCreate | 

try {
    final response = api.createAssessment(xSchoolId, assessmentCreate);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->createAssessment: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **assessmentCreate** | [**AssessmentCreate**](AssessmentCreate.md)|  | 

### Return type

[**Assessment**](Assessment.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createAssignment**
> Assignment createAssignment(xSchoolId, assignmentCreate)

Create an assignment for an assigned class and subject

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final AssignmentCreate assignmentCreate = ; // AssignmentCreate | 

try {
    final response = api.createAssignment(xSchoolId, assignmentCreate);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->createAssignment: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **assignmentCreate** | [**AssignmentCreate**](AssignmentCreate.md)|  | 

### Return type

[**Assignment**](Assignment.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createAttendanceSession**
> AttendanceSession createAttendanceSession(xSchoolId, attendanceSessionCreate, idempotencyKey)

Open a draft attendance session

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final AttendanceSessionCreate attendanceSessionCreate = ; // AttendanceSessionCreate | 
final String idempotencyKey = idempotencyKey_example; // String | Recommended for retries of bulk or create operations.

try {
    final response = api.createAttendanceSession(xSchoolId, attendanceSessionCreate, idempotencyKey);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->createAttendanceSession: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **attendanceSessionCreate** | [**AttendanceSessionCreate**](AttendanceSessionCreate.md)|  | 
 **idempotencyKey** | **String**| Recommended for retries of bulk or create operations. | [optional] 

### Return type

[**AttendanceSession**](AttendanceSession.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createCampus**
> Campus createCampus(xSchoolId, campusCreate)

Create a campus

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final CampusCreate campusCreate = ; // CampusCreate | 

try {
    final response = api.createCampus(xSchoolId, campusCreate);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->createCampus: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **campusCreate** | [**CampusCreate**](CampusCreate.md)|  | 

### Return type

[**Campus**](Campus.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createFileUploadIntent**
> FileUploadIntent createFileUploadIntent(xSchoolId, fileUploadIntentRequest)

Create a short-lived signed upload URL for an allowed file

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final FileUploadIntentRequest fileUploadIntentRequest = ; // FileUploadIntentRequest | 

try {
    final response = api.createFileUploadIntent(xSchoolId, fileUploadIntentRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->createFileUploadIntent: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **fileUploadIntentRequest** | [**FileUploadIntentRequest**](FileUploadIntentRequest.md)|  | 

### Return type

[**FileUploadIntent**](FileUploadIntent.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createGradeLevel**
> GradeLevel createGradeLevel(xSchoolId, gradeLevelCreate)

Create a grade level

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final GradeLevelCreate gradeLevelCreate = ; // GradeLevelCreate | 

try {
    final response = api.createGradeLevel(xSchoolId, gradeLevelCreate);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->createGradeLevel: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **gradeLevelCreate** | [**GradeLevelCreate**](GradeLevelCreate.md)|  | 

### Return type

[**GradeLevel**](GradeLevel.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createGuardian**
> Guardian createGuardian(xSchoolId, guardianCreate)

Create guardian contact record

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final GuardianCreate guardianCreate = ; // GuardianCreate | 

try {
    final response = api.createGuardian(xSchoolId, guardianCreate);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->createGuardian: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **guardianCreate** | [**GuardianCreate**](GuardianCreate.md)|  | 

### Return type

[**Guardian**](Guardian.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createLearningResource**
> LearningResource createLearningResource(xSchoolId, learningResourceCreate)

Create a resource referencing an uploaded file or approved URL

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final LearningResourceCreate learningResourceCreate = ; // LearningResourceCreate | 

try {
    final response = api.createLearningResource(xSchoolId, learningResourceCreate);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->createLearningResource: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **learningResourceCreate** | [**LearningResourceCreate**](LearningResourceCreate.md)|  | 

### Return type

[**LearningResource**](LearningResource.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createLeaveRequest**
> LeaveRequest createLeaveRequest(xSchoolId, leaveRequestCreate)

Parent or authorized student requests leave

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final LeaveRequestCreate leaveRequestCreate = ; // LeaveRequestCreate | 

try {
    final response = api.createLeaveRequest(xSchoolId, leaveRequestCreate);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->createLeaveRequest: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **leaveRequestCreate** | [**LeaveRequestCreate**](LeaveRequestCreate.md)|  | 

### Return type

[**LeaveRequest**](LeaveRequest.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createQuestionBankItem**
> Question createQuestionBankItem(xSchoolId, questionCreate)

Create a teacher-authored question-bank item

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final QuestionCreate questionCreate = ; // QuestionCreate | 

try {
    final response = api.createQuestionBankItem(xSchoolId, questionCreate);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->createQuestionBankItem: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **questionCreate** | [**QuestionCreate**](QuestionCreate.md)|  | 

### Return type

[**Question**](Question.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createQuestionGenerationJob**
> AiJob createQuestionGenerationJob(xSchoolId, questionGenerationRequest, idempotencyKey)

Queue AI question generation from a teacher-approved resource

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final QuestionGenerationRequest questionGenerationRequest = ; // QuestionGenerationRequest | 
final String idempotencyKey = idempotencyKey_example; // String | Recommended for retries of bulk or create operations.

try {
    final response = api.createQuestionGenerationJob(xSchoolId, questionGenerationRequest, idempotencyKey);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->createQuestionGenerationJob: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **questionGenerationRequest** | [**QuestionGenerationRequest**](QuestionGenerationRequest.md)|  | 
 **idempotencyKey** | **String**| Recommended for retries of bulk or create operations. | [optional] 

### Return type

[**AiJob**](AiJob.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createSection**
> Section createSection(xSchoolId, sectionCreate)

Create a class section

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final SectionCreate sectionCreate = ; // SectionCreate | 

try {
    final response = api.createSection(xSchoolId, sectionCreate);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->createSection: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **sectionCreate** | [**SectionCreate**](SectionCreate.md)|  | 

### Return type

[**Section**](Section.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createStaff**
> Staff createStaff(xSchoolId, staffCreate)

Create staff profile and optional user invitation

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final StaffCreate staffCreate = ; // StaffCreate | 

try {
    final response = api.createStaff(xSchoolId, staffCreate);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->createStaff: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **staffCreate** | [**StaffCreate**](StaffCreate.md)|  | 

### Return type

[**Staff**](Staff.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createStudent**
> Student createStudent(xSchoolId, studentCreate, idempotencyKey)

Register a student

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final StudentCreate studentCreate = ; // StudentCreate | 
final String idempotencyKey = idempotencyKey_example; // String | Recommended for retries of bulk or create operations.

try {
    final response = api.createStudent(xSchoolId, studentCreate, idempotencyKey);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->createStudent: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **studentCreate** | [**StudentCreate**](StudentCreate.md)|  | 
 **idempotencyKey** | **String**| Recommended for retries of bulk or create operations. | [optional] 

### Return type

[**Student**](Student.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createSubject**
> Subject createSubject(xSchoolId, subjectCreate)

Create a subject

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final SubjectCreate subjectCreate = ; // SubjectCreate | 

try {
    final response = api.createSubject(xSchoolId, subjectCreate);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->createSubject: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **subjectCreate** | [**SubjectCreate**](SubjectCreate.md)|  | 

### Return type

[**Subject**](Subject.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createTeachingAssignment**
> TeachingAssignment createTeachingAssignment(xSchoolId, teachingAssignmentCreate)

Assign a teacher to a section and subject

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final TeachingAssignmentCreate teachingAssignmentCreate = ; // TeachingAssignmentCreate | 

try {
    final response = api.createTeachingAssignment(xSchoolId, teachingAssignmentCreate);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->createTeachingAssignment: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **teachingAssignmentCreate** | [**TeachingAssignmentCreate**](TeachingAssignmentCreate.md)|  | 

### Return type

[**TeachingAssignment**](TeachingAssignment.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **decideLeaveRequest**
> LeaveRequest decideLeaveRequest(xSchoolId, leaveRequestId, leaveDecision)

Approve or reject a leave request

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final String leaveRequestId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final LeaveDecision leaveDecision = ; // LeaveDecision | 

try {
    final response = api.decideLeaveRequest(xSchoolId, leaveRequestId, leaveDecision);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->decideLeaveRequest: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **leaveRequestId** | **String**|  | 
 **leaveDecision** | [**LeaveDecision**](LeaveDecision.md)|  | 

### Return type

[**LeaveRequest**](LeaveRequest.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **enrollStudent**
> Enrollment enrollStudent(xSchoolId, enrollmentCreate)

Enroll or promote a student into a section for an academic year

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final EnrollmentCreate enrollmentCreate = ; // EnrollmentCreate | 

try {
    final response = api.enrollStudent(xSchoolId, enrollmentCreate);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->enrollStudent: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **enrollmentCreate** | [**EnrollmentCreate**](EnrollmentCreate.md)|  | 

### Return type

[**Enrollment**](Enrollment.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **finalizeAttendance**
> AttendanceSession finalizeAttendance(xSchoolId, sessionId)

Finalize a teacher-reviewed attendance session

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final String sessionId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.finalizeAttendance(xSchoolId, sessionId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->finalizeAttendance: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **sessionId** | **String**|  | 

### Return type

[**AttendanceSession**](AttendanceSession.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getAiJob**
> AiJob getAiJob(xSchoolId, jobId)

Get AI job progress and generated draft candidates

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final String jobId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.getAiJob(xSchoolId, jobId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->getAiJob: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **jobId** | **String**|  | 

### Return type

[**AiJob**](AiJob.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getCurrentUser**
> CurrentUser getCurrentUser(xSchoolId)

Get authenticated user and active school memberships

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.

try {
    final response = api.getCurrentUser(xSchoolId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->getCurrentUser: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 

### Return type

[**CurrentUser**](CurrentUser.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getDashboard**
> DashboardSummary getDashboard(xSchoolId)

Get role-aware dashboard summary

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.

try {
    final response = api.getDashboard(xSchoolId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->getDashboard: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 

### Return type

[**DashboardSummary**](DashboardSummary.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getSchoolProfile**
> SchoolProfile getSchoolProfile(xSchoolId)

Get school profile and settings visible to the current user

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.

try {
    final response = api.getSchoolProfile(xSchoolId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->getSchoolProfile: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 

### Return type

[**SchoolProfile**](SchoolProfile.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getSectionPerformance**
> SectionPerformance getSectionPerformance(xSchoolId, sectionId, from, to)

Get section-level assessment and topic performance aggregates

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final String sectionId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final Date from = 2013-10-20; // Date | 
final Date to = 2013-10-20; // Date | 

try {
    final response = api.getSectionPerformance(xSchoolId, sectionId, from, to);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->getSectionPerformance: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **sectionId** | **String**|  | 
 **from** | **Date**|  | [optional] 
 **to** | **Date**|  | [optional] 

### Return type

[**SectionPerformance**](SectionPerformance.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getStudent**
> Student getStudent(xSchoolId, studentId)

Get student profile and current enrollment

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final String studentId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.getStudent(xSchoolId, studentId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->getStudent: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **studentId** | **String**|  | 

### Return type

[**Student**](Student.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getStudentAttendanceSummary**
> AttendanceSummary getStudentAttendanceSummary(xSchoolId, studentId, academicYearId)

Get attendance percentage and date-wise history

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final String studentId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String academicYearId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.getStudentAttendanceSummary(xSchoolId, studentId, academicYearId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->getStudentAttendanceSummary: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **studentId** | **String**|  | 
 **academicYearId** | **String**|  | [optional] 

### Return type

[**AttendanceSummary**](AttendanceSummary.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getStudentProgress**
> StudentProgress getStudentProgress(xSchoolId, studentId, academicYearId)

Get student subject and topic progress from reviewed assessment data

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final String studentId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String academicYearId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.getStudentProgress(xSchoolId, studentId, academicYearId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->getStudentProgress: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **studentId** | **String**|  | 
 **academicYearId** | **String**|  | [optional] 

### Return type

[**StudentProgress**](StudentProgress.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listAcademicYears**
> AcademicYearPage listAcademicYears(xSchoolId, page, size)

List academic years

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final int page = 56; // int | 
final int size = 56; // int | 

try {
    final response = api.listAcademicYears(xSchoolId, page, size);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->listAcademicYears: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **page** | **int**|  | [optional] [default to 0]
 **size** | **int**|  | [optional] [default to 20]

### Return type

[**AcademicYearPage**](AcademicYearPage.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listAnnouncements**
> AnnouncementPage listAnnouncements(xSchoolId, page, size)

List announcements visible to the authenticated user

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final int page = 56; // int | 
final int size = 56; // int | 

try {
    final response = api.listAnnouncements(xSchoolId, page, size);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->listAnnouncements: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **page** | **int**|  | [optional] [default to 0]
 **size** | **int**|  | [optional] [default to 20]

### Return type

[**AnnouncementPage**](AnnouncementPage.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listAssessments**
> BuiltList<Assessment> listAssessments(xSchoolId, sectionId, status)

List assessments visible to the current user

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final String sectionId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String status = status_example; // String | 

try {
    final response = api.listAssessments(xSchoolId, sectionId, status);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->listAssessments: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **sectionId** | **String**|  | [optional] 
 **status** | **String**|  | [optional] 

### Return type

[**BuiltList&lt;Assessment&gt;**](Assessment.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listAssignmentSubmissions**
> BuiltList<AssignmentSubmission> listAssignmentSubmissions(xSchoolId, assignmentId, status)

Teacher views submissions for an assignment; students see only their own

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final String assignmentId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String status = status_example; // String | 

try {
    final response = api.listAssignmentSubmissions(xSchoolId, assignmentId, status);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->listAssignmentSubmissions: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **assignmentId** | **String**|  | 
 **status** | **String**|  | [optional] 

### Return type

[**BuiltList&lt;AssignmentSubmission&gt;**](AssignmentSubmission.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listAssignments**
> AssignmentPage listAssignments(xSchoolId, sectionId, status, page, size)

List assignments visible to the current user

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final String sectionId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String status = status_example; // String | 
final int page = 56; // int | 
final int size = 56; // int | 

try {
    final response = api.listAssignments(xSchoolId, sectionId, status, page, size);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->listAssignments: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **sectionId** | **String**|  | [optional] 
 **status** | **String**|  | [optional] 
 **page** | **int**|  | [optional] [default to 0]
 **size** | **int**|  | [optional] [default to 20]

### Return type

[**AssignmentPage**](AssignmentPage.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listAttendanceSessions**
> BuiltList<AttendanceSession> listAttendanceSessions(xSchoolId, sectionId, date, from, to)

List attendance sessions by date and section

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final String sectionId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final Date date = 2013-10-20; // Date | 
final Date from = 2013-10-20; // Date | 
final Date to = 2013-10-20; // Date | 

try {
    final response = api.listAttendanceSessions(xSchoolId, sectionId, date, from, to);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->listAttendanceSessions: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **sectionId** | **String**|  | [optional] 
 **date** | **Date**|  | [optional] 
 **from** | **Date**|  | [optional] 
 **to** | **Date**|  | [optional] 

### Return type

[**BuiltList&lt;AttendanceSession&gt;**](AttendanceSession.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listCampuses**
> BuiltList<Campus> listCampuses(xSchoolId)

List school campuses

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.

try {
    final response = api.listCampuses(xSchoolId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->listCampuses: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 

### Return type

[**BuiltList&lt;Campus&gt;**](Campus.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listGradeLevels**
> BuiltList<GradeLevel> listGradeLevels(xSchoolId)

List configured grades

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.

try {
    final response = api.listGradeLevels(xSchoolId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->listGradeLevels: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 

### Return type

[**BuiltList&lt;GradeLevel&gt;**](GradeLevel.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listLearningResources**
> LearningResourcePage listLearningResources(xSchoolId, subjectId, sectionId, page, size)

List published learning resources visible to the user

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final String subjectId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String sectionId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final int page = 56; // int | 
final int size = 56; // int | 

try {
    final response = api.listLearningResources(xSchoolId, subjectId, sectionId, page, size);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->listLearningResources: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **subjectId** | **String**|  | [optional] 
 **sectionId** | **String**|  | [optional] 
 **page** | **int**|  | [optional] [default to 0]
 **size** | **int**|  | [optional] [default to 20]

### Return type

[**LearningResourcePage**](LearningResourcePage.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listLeaveRequests**
> BuiltList<LeaveRequest> listLeaveRequests(xSchoolId, status)

List leave requests visible to the current user or authorized staff

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final String status = status_example; // String | 

try {
    final response = api.listLeaveRequests(xSchoolId, status);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->listLeaveRequests: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **status** | **String**|  | [optional] 

### Return type

[**BuiltList&lt;LeaveRequest&gt;**](LeaveRequest.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listMyTeachingAssignments**
> BuiltList<TeachingAssignment> listMyTeachingAssignments(xSchoolId, academicYearId)

Get teaching assignments for the current teacher

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final String academicYearId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.listMyTeachingAssignments(xSchoolId, academicYearId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->listMyTeachingAssignments: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **academicYearId** | **String**|  | [optional] 

### Return type

[**BuiltList&lt;TeachingAssignment&gt;**](TeachingAssignment.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listNotifications**
> NotificationPage listNotifications(xSchoolId, unreadOnly, page, size)

Get current user's notification inbox

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final bool unreadOnly = true; // bool | 
final int page = 56; // int | 
final int size = 56; // int | 

try {
    final response = api.listNotifications(xSchoolId, unreadOnly, page, size);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->listNotifications: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **unreadOnly** | **bool**|  | [optional] [default to false]
 **page** | **int**|  | [optional] [default to 0]
 **size** | **int**|  | [optional] [default to 20]

### Return type

[**NotificationPage**](NotificationPage.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listQuestionBankItems**
> QuestionPage listQuestionBankItems(xSchoolId, subjectId, questionType, difficulty, page, size)

Search approved and draft question-bank items

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final String subjectId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String questionType = questionType_example; // String | 
final String difficulty = difficulty_example; // String | 
final int page = 56; // int | 
final int size = 56; // int | 

try {
    final response = api.listQuestionBankItems(xSchoolId, subjectId, questionType, difficulty, page, size);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->listQuestionBankItems: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **subjectId** | **String**|  | [optional] 
 **questionType** | **String**|  | [optional] 
 **difficulty** | **String**|  | [optional] 
 **page** | **int**|  | [optional] [default to 0]
 **size** | **int**|  | [optional] [default to 20]

### Return type

[**QuestionPage**](QuestionPage.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listQuestionGenerationJobs**
> BuiltList<AiJob> listQuestionGenerationJobs(xSchoolId, status)

List AI generation jobs requested by the current teacher

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final String status = status_example; // String | 

try {
    final response = api.listQuestionGenerationJobs(xSchoolId, status);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->listQuestionGenerationJobs: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **status** | **String**|  | [optional] 

### Return type

[**BuiltList&lt;AiJob&gt;**](AiJob.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listSectionStudents**
> StudentPage listSectionStudents(xSchoolId, sectionId, page, size)

List active students in a section for teacher workflows

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final String sectionId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final int page = 56; // int | 
final int size = 56; // int | 

try {
    final response = api.listSectionStudents(xSchoolId, sectionId, page, size);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->listSectionStudents: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **sectionId** | **String**|  | 
 **page** | **int**|  | [optional] [default to 0]
 **size** | **int**|  | [optional] [default to 20]

### Return type

[**StudentPage**](StudentPage.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listSections**
> BuiltList<Section> listSections(xSchoolId, gradeLevelId, campusId)

List sections, optionally by grade or campus

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final String gradeLevelId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String campusId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.listSections(xSchoolId, gradeLevelId, campusId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->listSections: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **gradeLevelId** | **String**|  | [optional] 
 **campusId** | **String**|  | [optional] 

### Return type

[**BuiltList&lt;Section&gt;**](Section.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listStaff**
> StaffPage listStaff(xSchoolId, q, page, size)

Search staff members

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final String q = q_example; // String | 
final int page = 56; // int | 
final int size = 56; // int | 

try {
    final response = api.listStaff(xSchoolId, q, page, size);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->listStaff: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **q** | **String**|  | [optional] 
 **page** | **int**|  | [optional] [default to 0]
 **size** | **int**|  | [optional] [default to 20]

### Return type

[**StaffPage**](StaffPage.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listStudentGuardians**
> BuiltList<Guardian> listStudentGuardians(xSchoolId, studentId)

List guardians linked to a student; visible only to authorized staff and linked guardians

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final String studentId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.listStudentGuardians(xSchoolId, studentId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->listStudentGuardians: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **studentId** | **String**|  | 

### Return type

[**BuiltList&lt;Guardian&gt;**](Guardian.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listStudents**
> StudentPage listStudents(xSchoolId, q, sectionId, status, page, size)

Search and list students

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final String q = q_example; // String | 
final String sectionId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String status = status_example; // String | 
final int page = 56; // int | 
final int size = 56; // int | 

try {
    final response = api.listStudents(xSchoolId, q, sectionId, status, page, size);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->listStudents: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **q** | **String**|  | [optional] 
 **sectionId** | **String**|  | [optional] 
 **status** | **String**|  | [optional] 
 **page** | **int**|  | [optional] [default to 0]
 **size** | **int**|  | [optional] [default to 20]

### Return type

[**StudentPage**](StudentPage.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listSubjects**
> BuiltList<Subject> listSubjects(xSchoolId)

List subjects

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.

try {
    final response = api.listSubjects(xSchoolId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->listSubjects: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 

### Return type

[**BuiltList&lt;Subject&gt;**](Subject.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listTeachingAssignments**
> BuiltList<TeachingAssignment> listTeachingAssignments(xSchoolId, academicYearId, sectionId)

List school teaching assignments

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final String academicYearId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String sectionId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.listTeachingAssignments(xSchoolId, academicYearId, sectionId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->listTeachingAssignments: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **academicYearId** | **String**|  | [optional] 
 **sectionId** | **String**|  | [optional] 

### Return type

[**BuiltList&lt;TeachingAssignment&gt;**](TeachingAssignment.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **markNotificationRead**
> markNotificationRead(xSchoolId, notificationId)

Mark one notification as read

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final String notificationId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    api.markNotificationRead(xSchoolId, notificationId);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->markNotificationRead: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **notificationId** | **String**|  | 

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **publishAssessment**
> Assessment publishAssessment(xSchoolId, assessmentId)

Publish and schedule an assessment

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final String assessmentId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.publishAssessment(xSchoolId, assessmentId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->publishAssessment: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **assessmentId** | **String**|  | 

### Return type

[**Assessment**](Assessment.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **registerDevice**
> registerDevice(deviceRegistration)

Register an FCM device token for the authenticated user

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final DeviceRegistration deviceRegistration = ; // DeviceRegistration | 

try {
    api.registerDevice(deviceRegistration);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->registerDevice: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **deviceRegistration** | [**DeviceRegistration**](DeviceRegistration.md)|  | 

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **replaceStudentGuardians**
> replaceStudentGuardians(xSchoolId, studentId, studentGuardianLinks)

Replace guardian links and communication permissions

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final String studentId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final StudentGuardianLinks studentGuardianLinks = ; // StudentGuardianLinks | 

try {
    api.replaceStudentGuardians(xSchoolId, studentId, studentGuardianLinks);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->replaceStudentGuardians: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **studentId** | **String**|  | 
 **studentGuardianLinks** | [**StudentGuardianLinks**](StudentGuardianLinks.md)|  | 

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **reviewAiGeneratedQuestions**
> AiQuestionReviewResult reviewAiGeneratedQuestions(xSchoolId, jobId, aiQuestionReview)

Approve, edit or reject generated question candidates

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final String jobId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final AiQuestionReview aiQuestionReview = ; // AiQuestionReview | 

try {
    final response = api.reviewAiGeneratedQuestions(xSchoolId, jobId, aiQuestionReview);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->reviewAiGeneratedQuestions: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **jobId** | **String**|  | 
 **aiQuestionReview** | [**AiQuestionReview**](AiQuestionReview.md)|  | 

### Return type

[**AiQuestionReviewResult**](AiQuestionReviewResult.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **reviewAssignmentSubmission**
> AssignmentSubmission reviewAssignmentSubmission(xSchoolId, assignmentId, submissionId, submissionReview)

Teacher grades and provides feedback on a submission

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final String assignmentId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String submissionId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final SubmissionReview submissionReview = ; // SubmissionReview | 

try {
    final response = api.reviewAssignmentSubmission(xSchoolId, assignmentId, submissionId, submissionReview);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->reviewAssignmentSubmission: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **assignmentId** | **String**|  | 
 **submissionId** | **String**|  | 
 **submissionReview** | [**SubmissionReview**](SubmissionReview.md)|  | 

### Return type

[**AssignmentSubmission**](AssignmentSubmission.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **revokeDevice**
> revokeDevice(deviceRevocation)

Revoke the current device token

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final DeviceRevocation deviceRevocation = ; // DeviceRevocation | 

try {
    api.revokeDevice(deviceRevocation);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->revokeDevice: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **deviceRevocation** | [**DeviceRevocation**](DeviceRevocation.md)|  | 

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **startAssessmentAttempt**
> AssessmentAttempt startAssessmentAttempt(xSchoolId, assessmentId, idempotencyKey)

Start an assessment attempt for the authenticated student

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final String assessmentId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String idempotencyKey = idempotencyKey_example; // String | Recommended for retries of bulk or create operations.

try {
    final response = api.startAssessmentAttempt(xSchoolId, assessmentId, idempotencyKey);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->startAssessmentAttempt: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **assessmentId** | **String**|  | 
 **idempotencyKey** | **String**| Recommended for retries of bulk or create operations. | [optional] 

### Return type

[**AssessmentAttempt**](AssessmentAttempt.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **submitAssessmentAttempt**
> AssessmentAttempt submitAssessmentAttempt(xSchoolId, attemptId, assessmentAttemptSubmit, idempotencyKey)

Submit answers and finalize a student assessment attempt

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final String attemptId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final AssessmentAttemptSubmit assessmentAttemptSubmit = ; // AssessmentAttemptSubmit | 
final String idempotencyKey = idempotencyKey_example; // String | Recommended for retries of bulk or create operations.

try {
    final response = api.submitAssessmentAttempt(xSchoolId, attemptId, assessmentAttemptSubmit, idempotencyKey);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->submitAssessmentAttempt: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **attemptId** | **String**|  | 
 **assessmentAttemptSubmit** | [**AssessmentAttemptSubmit**](AssessmentAttemptSubmit.md)|  | 
 **idempotencyKey** | **String**| Recommended for retries of bulk or create operations. | [optional] 

### Return type

[**AssessmentAttempt**](AssessmentAttempt.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **submitAssignment**
> AssignmentSubmission submitAssignment(xSchoolId, assignmentId, assignmentSubmissionCreate, idempotencyKey)

Submit or resubmit assignment work as the authenticated student

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final String assignmentId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final AssignmentSubmissionCreate assignmentSubmissionCreate = ; // AssignmentSubmissionCreate | 
final String idempotencyKey = idempotencyKey_example; // String | Recommended for retries of bulk or create operations.

try {
    final response = api.submitAssignment(xSchoolId, assignmentId, assignmentSubmissionCreate, idempotencyKey);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->submitAssignment: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **assignmentId** | **String**|  | 
 **assignmentSubmissionCreate** | [**AssignmentSubmissionCreate**](AssignmentSubmissionCreate.md)|  | 
 **idempotencyKey** | **String**| Recommended for retries of bulk or create operations. | [optional] 

### Return type

[**AssignmentSubmission**](AssignmentSubmission.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateQuestionBankItem**
> Question updateQuestionBankItem(xSchoolId, questionId, questionPatch)

Edit a question-bank item owned by the school

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final String questionId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final QuestionPatch questionPatch = ; // QuestionPatch | 

try {
    final response = api.updateQuestionBankItem(xSchoolId, questionId, questionPatch);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->updateQuestionBankItem: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **questionId** | **String**|  | 
 **questionPatch** | [**QuestionPatch**](QuestionPatch.md)|  | 

### Return type

[**Question**](Question.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/merge-patch+json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateSchoolProfile**
> SchoolProfile updateSchoolProfile(xSchoolId, schoolProfilePatch)

Update school profile and configurable policy settings

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final SchoolProfilePatch schoolProfilePatch = ; // SchoolProfilePatch | 

try {
    final response = api.updateSchoolProfile(xSchoolId, schoolProfilePatch);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->updateSchoolProfile: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **schoolProfilePatch** | [**SchoolProfilePatch**](SchoolProfilePatch.md)|  | 

### Return type

[**SchoolProfile**](SchoolProfile.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/merge-patch+json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateStudent**
> Student updateStudent(xSchoolId, studentId, studentPatch)

Update editable student profile fields

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final String studentId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final StudentPatch studentPatch = ; // StudentPatch | 

try {
    final response = api.updateStudent(xSchoolId, studentId, studentPatch);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->updateStudent: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **studentId** | **String**|  | 
 **studentPatch** | [**StudentPatch**](StudentPatch.md)|  | 

### Return type

[**Student**](Student.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/merge-patch+json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **upsertAttendanceRecords**
> AttendanceBulkResult upsertAttendanceRecords(xSchoolId, sessionId, attendanceBulkUpsert, idempotencyKey)

Bulk save attendance records; safe to retry with the same idempotency key

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final String xSchoolId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | School context selector. Server validates active membership and permissions.
final String sessionId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final AttendanceBulkUpsert attendanceBulkUpsert = ; // AttendanceBulkUpsert | 
final String idempotencyKey = idempotencyKey_example; // String | Recommended for retries of bulk or create operations.

try {
    final response = api.upsertAttendanceRecords(xSchoolId, sessionId, attendanceBulkUpsert, idempotencyKey);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->upsertAttendanceRecords: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **String**| School context selector. Server validates active membership and permissions. | 
 **sessionId** | **String**|  | 
 **attendanceBulkUpsert** | [**AttendanceBulkUpsert**](AttendanceBulkUpsert.md)|  | 
 **idempotencyKey** | **String**| Recommended for retries of bulk or create operations. | [optional] 

### Return type

[**AttendanceBulkResult**](AttendanceBulkResult.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

