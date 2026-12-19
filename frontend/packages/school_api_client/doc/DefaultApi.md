# school_api_client.api.DefaultApi

## Load the API package
```dart
import 'package:school_api_client/api.dart';
```

All URIs are relative to *http://localhost:8080/api/v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**archiveAcademicYear**](DefaultApi.md#archiveacademicyear) | **POST** /academic-years/{academicYearId}/archive | Archive an academic year
[**archiveSection**](DefaultApi.md#archivesection) | **POST** /sections/{sectionId}/archive | Archive a section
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
[**createPlatformSchool**](DefaultApi.md#createplatformschool) | **POST** /platform/schools | Create a school and its default campus (Platform Admin)
[**createQuestionBankItem**](DefaultApi.md#createquestionbankitem) | **POST** /question-bank | Create a teacher-authored question-bank item
[**createQuestionGenerationJob**](DefaultApi.md#createquestiongenerationjob) | **POST** /ai/question-generation-jobs | Queue AI question generation from a teacher-approved resource
[**createSection**](DefaultApi.md#createsection) | **POST** /sections | Create a class section in an academic year
[**createStaff**](DefaultApi.md#createstaff) | **POST** /staff | Create staff profile and optional user invitation
[**createStudent**](DefaultApi.md#createstudent) | **POST** /students | Register a student
[**createSubject**](DefaultApi.md#createsubject) | **POST** /subjects | Create a subject
[**createTeachingAssignment**](DefaultApi.md#createteachingassignment) | **POST** /teaching-assignments | Assign a teacher to a section and subject
[**decideLeaveRequest**](DefaultApi.md#decideleaverequest) | **POST** /leave-requests/{leaveRequestId}/decision | Approve or reject a leave request
[**enrollStudent**](DefaultApi.md#enrollstudent) | **POST** /student-enrollments | Enroll or promote a student into a section for an academic year
[**finalizeAttendance**](DefaultApi.md#finalizeattendance) | **POST** /attendance/sessions/{sessionId}/finalize | Finalize a teacher-reviewed attendance session
[**finalizeSchoolCode**](DefaultApi.md#finalizeschoolcode) | **POST** /school/code-finalization | Set the selected school&#39;s permanent code (once)
[**getAcademicYear**](DefaultApi.md#getacademicyear) | **GET** /academic-years/{academicYearId} | Get an academic year
[**getAiJob**](DefaultApi.md#getaijob) | **GET** /ai/jobs/{jobId} | Get AI job progress and generated draft candidates
[**getCurrentUser**](DefaultApi.md#getcurrentuser) | **GET** /me | Get authenticated user and active school memberships
[**getDashboard**](DefaultApi.md#getdashboard) | **GET** /dashboard | Get role-aware dashboard summary
[**getPlatformSchool**](DefaultApi.md#getplatformschool) | **GET** /platform/schools/{schoolId} | Get a school and its default campus (Platform Admin)
[**getSchoolProfile**](DefaultApi.md#getschoolprofile) | **GET** /school/profile | Get the selected school&#39;s profile
[**getSection**](DefaultApi.md#getsection) | **GET** /sections/{sectionId} | Get a section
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
[**listCampuses**](DefaultApi.md#listcampuses) | **GET** /campuses | List the selected school&#39;s campuses
[**listGradeLevels**](DefaultApi.md#listgradelevels) | **GET** /grade-levels | List the school&#39;s grade levels
[**listLearningResources**](DefaultApi.md#listlearningresources) | **GET** /resources | List published learning resources visible to the user
[**listLeaveRequests**](DefaultApi.md#listleaverequests) | **GET** /leave-requests | List leave requests visible to the current user or authorized staff
[**listMyTeachingAssignments**](DefaultApi.md#listmyteachingassignments) | **GET** /me/teaching-assignments | Get teaching assignments for the current teacher
[**listNotifications**](DefaultApi.md#listnotifications) | **GET** /notifications | Get current user&#39;s notification inbox
[**listPlatformSchools**](DefaultApi.md#listplatformschools) | **GET** /platform/schools | List schools (Platform Admin)
[**listQuestionBankItems**](DefaultApi.md#listquestionbankitems) | **GET** /question-bank | Search approved and draft question-bank items
[**listQuestionGenerationJobs**](DefaultApi.md#listquestiongenerationjobs) | **GET** /ai/question-generation-jobs | List AI generation jobs requested by the current teacher
[**listSectionStudents**](DefaultApi.md#listsectionstudents) | **GET** /sections/{sectionId}/students | List active students in a section for teacher workflows
[**listSections**](DefaultApi.md#listsections) | **GET** /sections | List the sections of one academic year
[**listStaff**](DefaultApi.md#liststaff) | **GET** /staff | Search staff members
[**listStudentGuardians**](DefaultApi.md#liststudentguardians) | **GET** /students/{studentId}/guardians | List guardians linked to a student; visible only to authorized staff and linked guardians
[**listStudents**](DefaultApi.md#liststudents) | **GET** /students | Search and list students
[**listSubjects**](DefaultApi.md#listsubjects) | **GET** /subjects | List the school&#39;s subjects
[**listTeachingAssignments**](DefaultApi.md#listteachingassignments) | **GET** /teaching-assignments | List school teaching assignments
[**markNotificationRead**](DefaultApi.md#marknotificationread) | **POST** /notifications/{notificationId}/read | Mark one notification as read
[**publishAssessment**](DefaultApi.md#publishassessment) | **POST** /assessments/{assessmentId}/publish | Publish and schedule an assessment
[**registerDevice**](DefaultApi.md#registerdevice) | **POST** /devices | Register an FCM device token for the authenticated user
[**replaceStudentGuardians**](DefaultApi.md#replacestudentguardians) | **PUT** /students/{studentId}/guardians | Replace guardian links and communication permissions
[**reviewAiGeneratedQuestions**](DefaultApi.md#reviewaigeneratedquestions) | **POST** /ai/jobs/{jobId}/review | Approve, edit or reject generated question candidates
[**reviewAssignmentSubmission**](DefaultApi.md#reviewassignmentsubmission) | **POST** /assignments/{assignmentId}/submissions/{submissionId}/review | Teacher grades and provides feedback on a submission
[**revokeDevice**](DefaultApi.md#revokedevice) | **DELETE** /devices | Revoke the current device token
[**setCurrentAcademicYear**](DefaultApi.md#setcurrentacademicyear) | **POST** /academic-years/{academicYearId}/current | Make an academic year the school&#39;s current year
[**startAssessmentAttempt**](DefaultApi.md#startassessmentattempt) | **POST** /assessments/{assessmentId}/attempts | Start an assessment attempt for the authenticated student
[**submitAssessmentAttempt**](DefaultApi.md#submitassessmentattempt) | **POST** /assessment-attempts/{attemptId}/submit | Submit answers and finalize a student assessment attempt
[**submitAssignment**](DefaultApi.md#submitassignment) | **POST** /assignments/{assignmentId}/submissions | Submit or resubmit assignment work as the authenticated student
[**updateAcademicYear**](DefaultApi.md#updateacademicyear) | **PATCH** /academic-years/{academicYearId} | Update an academic year
[**updateCampus**](DefaultApi.md#updatecampus) | **PATCH** /campuses/{campusId} | Update a campus
[**updateGradeLevel**](DefaultApi.md#updategradelevel) | **PATCH** /grade-levels/{gradeLevelId} | Update a grade level
[**updatePlatformSchool**](DefaultApi.md#updateplatformschool) | **PATCH** /platform/schools/{schoolId} | Update a school&#39;s profile or status (Platform Admin)
[**updatePlatformSchoolDefaultCampus**](DefaultApi.md#updateplatformschooldefaultcampus) | **PATCH** /platform/schools/{schoolId}/default-campus | Update a school&#39;s default campus name and address (Platform Admin)
[**updateQuestionBankItem**](DefaultApi.md#updatequestionbankitem) | **PATCH** /question-bank/{questionId} | Edit a question-bank item owned by the school
[**updateSchoolProfile**](DefaultApi.md#updateschoolprofile) | **PATCH** /school/profile | Update the selected school&#39;s editable profile fields
[**updateSection**](DefaultApi.md#updatesection) | **PATCH** /sections/{sectionId} | Update a section
[**updateStudent**](DefaultApi.md#updatestudent) | **PATCH** /students/{studentId} | Update editable student profile fields
[**updateSubject**](DefaultApi.md#updatesubject) | **PATCH** /subjects/{subjectId} | Update a subject
[**upsertAttendanceRecords**](DefaultApi.md#upsertattendancerecords) | **PUT** /attendance/sessions/{sessionId}/records | Bulk save attendance records; safe to retry with the same idempotency key


# **archiveAcademicYear**
> AcademicYear archiveAcademicYear(xSchoolId, academicYearId, versionedCommand)

Archive an academic year

Requires ACADEMIC_STRUCTURE_MANAGE. Sets the status to ARCHIVED; the year then becomes read-only and stops counting for date overlap. Archiving the current year or an already ARCHIVED year returns 409 ACADEMIC_YEAR_STATE_CONFLICT. Years are never deleted. A stale `version` returns 409 VERSION_CONFLICT; a missing or foreign id returns 404 NOT_FOUND. Returns the whole updated year.

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final int academicYearId = 789; // int | 
final VersionedCommand versionedCommand = ; // VersionedCommand | 

try {
    final response = api.archiveAcademicYear(xSchoolId, academicYearId, versionedCommand);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->archiveAcademicYear: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **academicYearId** | **int**|  | 
 **versionedCommand** | [**VersionedCommand**](VersionedCommand.md)|  | 

### Return type

[**AcademicYear**](AcademicYear.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **archiveSection**
> Section archiveSection(xSchoolId, sectionId, versionedCommand)

Archive a section

Requires ACADEMIC_STRUCTURE_MANAGE. Sets the status to ARCHIVED; sections are never deleted. Archiving an already ARCHIVED section, or a section of an ARCHIVED year, returns 409 SECTION_STATE_CONFLICT. A stale `version` returns 409 VERSION_CONFLICT; a missing or foreign id returns 404 NOT_FOUND. Returns the whole updated section.

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final int sectionId = 789; // int | 
final VersionedCommand versionedCommand = ; // VersionedCommand | 

try {
    final response = api.archiveSection(xSchoolId, sectionId, versionedCommand);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->archiveSection: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **sectionId** | **int**|  | 
 **versionedCommand** | [**VersionedCommand**](VersionedCommand.md)|  | 

### Return type

[**Section**](Section.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **completeFileUpload**
> FileAsset completeFileUpload(xSchoolId, fileId)

Confirm upload and initiate malware/content checks

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final int fileId = 789; // int | 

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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **fileId** | **int**|  | 

### Return type

[**FileAsset**](FileAsset.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createAcademicYear**
> AcademicYear createAcademicYear(xSchoolId, academicYearCreate)

Create an academic year

Requires ACADEMIC_STRUCTURE_MANAGE. The new year is PLANNED and not current; use setCurrentAcademicYear to make it current. endsOn must be after startsOn (otherwise 400 VALIDATION_FAILED with a fieldErrors entry for `endsOn`). A name already used in the school (case-insensitively, including by an ARCHIVED year) returns 409 DUPLICATE_NAME with a fieldErrors entry for `name`. A date range that overlaps another non-ARCHIVED year of the school returns 409 ACADEMIC_YEAR_OVERLAP with fieldErrors entries for `startsOn` and `endsOn`.

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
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
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **announcementCreate** | [**AnnouncementCreate**](AnnouncementCreate.md)|  | 

### Return type

[**Announcement**](Announcement.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createAssessment**
> Assessment createAssessment(xSchoolId, assessmentCreate)

Create a draft assessment from approved question-bank items

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **assessmentCreate** | [**AssessmentCreate**](AssessmentCreate.md)|  | 

### Return type

[**Assessment**](Assessment.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createAssignment**
> Assignment createAssignment(xSchoolId, assignmentCreate)

Create an assignment for an assigned class and subject

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **assignmentCreate** | [**AssignmentCreate**](AssignmentCreate.md)|  | 

### Return type

[**Assignment**](Assignment.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createAttendanceSession**
> AttendanceSession createAttendanceSession(xSchoolId, attendanceSessionCreate, idempotencyKey)

Open a draft attendance session

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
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

Requires SCHOOL_PROFILE_MANAGE. The new campus is ACTIVE. The school's first campus always becomes the default, whatever `isDefault` says. With `isDefault: true` on a later campus, the new campus becomes the default and the previous default stops being the default, in one transaction. A code already used in the school (including by an INACTIVE campus, because codes stay reserved) returns 409 DUPLICATE_CODE with a fieldErrors entry for `code`; retrying a create that already succeeded therefore returns 409 DUPLICATE_CODE rather than a second campus.

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **campusCreate** | [**CampusCreate**](CampusCreate.md)|  | 

### Return type

[**Campus**](Campus.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createFileUploadIntent**
> FileUploadIntent createFileUploadIntent(xSchoolId, fileUploadIntentRequest)

Create a short-lived signed upload URL for an allowed file

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **fileUploadIntentRequest** | [**FileUploadIntentRequest**](FileUploadIntentRequest.md)|  | 

### Return type

[**FileUploadIntent**](FileUploadIntent.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createGradeLevel**
> GradeLevel createGradeLevel(xSchoolId, gradeLevelCreate)

Create a grade level

Requires ACADEMIC_STRUCTURE_MANAGE. The new grade level is ACTIVE. A code already used in the school (case-insensitively, including by an INACTIVE grade) returns 409 DUPLICATE_CODE with a fieldErrors entry for `code`. A displayOrder already used in the school returns 409 DUPLICATE_DISPLAY_ORDER with a fieldErrors entry for `displayOrder`.

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **gradeLevelCreate** | [**GradeLevelCreate**](GradeLevelCreate.md)|  | 

### Return type

[**GradeLevel**](GradeLevel.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createGuardian**
> Guardian createGuardian(xSchoolId, guardianCreate)

Create guardian contact record

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **guardianCreate** | [**GuardianCreate**](GuardianCreate.md)|  | 

### Return type

[**Guardian**](Guardian.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createLearningResource**
> LearningResource createLearningResource(xSchoolId, learningResourceCreate)

Create a resource referencing an uploaded file or approved URL

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **learningResourceCreate** | [**LearningResourceCreate**](LearningResourceCreate.md)|  | 

### Return type

[**LearningResource**](LearningResource.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createLeaveRequest**
> LeaveRequest createLeaveRequest(xSchoolId, leaveRequestCreate)

Parent or authorized student requests leave

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **leaveRequestCreate** | [**LeaveRequestCreate**](LeaveRequestCreate.md)|  | 

### Return type

[**LeaveRequest**](LeaveRequest.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createPlatformSchool**
> PlatformSchool createPlatformSchool(platformSchoolCreate)

Create a school and its default campus (Platform Admin)

Platform operation (ADR-028): does not use school context and ignores X-School-Id if sent. Requires the platform permission SCHOOL_CREATE; any other caller gets 403 PERMISSION_DENIED. Creates the school (status ACTIVE, defaultLanguage `en`, a temporary code `TMP-` plus 8 characters) and its default campus (code MAIN, name \"Main campus\", ACTIVE, default, with the address sent) in one transaction, with the SCHOOL_CREATED and CAMPUS_CREATED audit rows; any failure creates nothing. In the unlikely event of a temporary-code collision the response is 409 DUPLICATE_CODE with a fieldErrors entry for `code`; retry the request. There is no Idempotency-Key in this version: retrying a create that already succeeded creates a second school, so clients must not resubmit while a create is in flight. Returns the new school with its default campus.

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final PlatformSchoolCreate platformSchoolCreate = ; // PlatformSchoolCreate | 

try {
    final response = api.createPlatformSchool(platformSchoolCreate);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->createPlatformSchool: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **platformSchoolCreate** | [**PlatformSchoolCreate**](PlatformSchoolCreate.md)|  | 

### Return type

[**PlatformSchool**](PlatformSchool.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createQuestionBankItem**
> Question createQuestionBankItem(xSchoolId, questionCreate)

Create a teacher-authored question-bank item

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **questionCreate** | [**QuestionCreate**](QuestionCreate.md)|  | 

### Return type

[**Question**](Question.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createQuestionGenerationJob**
> AiJob createQuestionGenerationJob(xSchoolId, questionGenerationRequest, idempotencyKey)

Queue AI question generation from a teacher-approved resource

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **questionGenerationRequest** | [**QuestionGenerationRequest**](QuestionGenerationRequest.md)|  | 
 **idempotencyKey** | **String**| Recommended for retries of bulk or create operations. | [optional] 

### Return type

[**AiJob**](AiJob.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createSection**
> Section createSection(xSchoolId, sectionCreate)

Create a class section in an academic year

Requires ACADEMIC_STRUCTURE_MANAGE. The new section is ACTIVE. academicYearId, gradeLevelId and campusId must belong to the selected school; any id that does not exist or belongs to another school returns the same 404 NOT_FOUND. An ARCHIVED year, an INACTIVE grade level or an INACTIVE campus returns 409 SECTION_STATE_CONFLICT with a fieldErrors entry for the offending field. A name already used by a section of the same year and grade (case-insensitively, including ARCHIVED sections) returns 409 DUPLICATE_NAME with a fieldErrors entry for `name`.

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **sectionCreate** | [**SectionCreate**](SectionCreate.md)|  | 

### Return type

[**Section**](Section.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createStaff**
> Staff createStaff(xSchoolId, staffCreate)

Create staff profile and optional user invitation

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **staffCreate** | [**StaffCreate**](StaffCreate.md)|  | 

### Return type

[**Staff**](Staff.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createStudent**
> Student createStudent(xSchoolId, studentCreate, idempotencyKey)

Register a student

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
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

Requires SUBJECT_MANAGE, held by SCHOOL_ADMIN and PRINCIPAL (ADR-031). The new subject is ACTIVE. A code already used in the school (case-insensitively, including by an INACTIVE subject) returns 409 DUPLICATE_CODE with a fieldErrors entry for `code`.

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **subjectCreate** | [**SubjectCreate**](SubjectCreate.md)|  | 

### Return type

[**Subject**](Subject.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createTeachingAssignment**
> TeachingAssignment createTeachingAssignment(xSchoolId, teachingAssignmentCreate)

Assign a teacher to a section and subject

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **teachingAssignmentCreate** | [**TeachingAssignmentCreate**](TeachingAssignmentCreate.md)|  | 

### Return type

[**TeachingAssignment**](TeachingAssignment.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **decideLeaveRequest**
> LeaveRequest decideLeaveRequest(xSchoolId, leaveRequestId, leaveDecision)

Approve or reject a leave request

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final int leaveRequestId = 789; // int | 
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **leaveRequestId** | **int**|  | 
 **leaveDecision** | [**LeaveDecision**](LeaveDecision.md)|  | 

### Return type

[**LeaveRequest**](LeaveRequest.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **enrollStudent**
> Enrollment enrollStudent(xSchoolId, enrollmentCreate)

Enroll or promote a student into a section for an academic year

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **enrollmentCreate** | [**EnrollmentCreate**](EnrollmentCreate.md)|  | 

### Return type

[**Enrollment**](Enrollment.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **finalizeAttendance**
> AttendanceSession finalizeAttendance(xSchoolId, sessionId)

Finalize a teacher-reviewed attendance session

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final int sessionId = 789; // int | 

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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **sessionId** | **int**|  | 

### Return type

[**AttendanceSession**](AttendanceSession.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **finalizeSchoolCode**
> SchoolProfile finalizeSchoolCode(xSchoolId, schoolCodeFinalization)

Set the selected school's permanent code (once)

Replaces the school's temporary code with the permanent code chosen by the Principal (ADR-029). Requires SCHOOL_CODE_FINALIZE, held only by PRINCIPAL; every other role, including School Admin, gets 403 PERMISSION_DENIED. The code can be set only once: any later attempt, even with the same code, returns 409 SCHOOL_CODE_STATE_CONFLICT, which is checked before uniqueness. An invalid code (see SchoolCodeFinalization) returns 400 VALIDATION_FAILED with a fieldErrors entry for `code`; the server never trims or changes the case of the code. A code already used by another school, in any letter case, returns 409 DUPLICATE_CODE with a fieldErrors entry for `code`. The body must carry the school `version` last read (SchoolProfile.version, shared with updateSchoolProfile); a stale version returns 409 VERSION_CONFLICT. One SCHOOL_CODE_FINALIZED audit row is written in the same transaction. There is no code-availability endpoint. Returns the whole updated profile with its new code, `codeFinalizedAt` and new version.

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final SchoolCodeFinalization schoolCodeFinalization = ; // SchoolCodeFinalization | 

try {
    final response = api.finalizeSchoolCode(xSchoolId, schoolCodeFinalization);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->finalizeSchoolCode: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **schoolCodeFinalization** | [**SchoolCodeFinalization**](SchoolCodeFinalization.md)|  | 

### Return type

[**SchoolProfile**](SchoolProfile.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getAcademicYear**
> AcademicYear getAcademicYear(xSchoolId, academicYearId)

Get an academic year

Requires ACADEMIC_STRUCTURE_READ. An id that does not exist or belongs to another school returns the same 404 NOT_FOUND.

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final int academicYearId = 789; // int | 

try {
    final response = api.getAcademicYear(xSchoolId, academicYearId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->getAcademicYear: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **academicYearId** | **int**|  | 

### Return type

[**AcademicYear**](AcademicYear.md)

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
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final int jobId = 789; // int | 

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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **jobId** | **int**|  | 

### Return type

[**AiJob**](AiJob.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getCurrentUser**
> CurrentUser getCurrentUser()

Get authenticated user and active school memberships

Callable before a school is chosen: this endpoint does not use school context and ignores X-School-Id if sent. Returns only the caller's ACTIVE memberships of ACTIVE schools. Clients use the list to pick a school context for subsequent requests. Role codes in the response are informational for UX only; the backend remains authoritative for authorization.

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();

try {
    final response = api.getCurrentUser();
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->getCurrentUser: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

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
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.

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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 

### Return type

[**DashboardSummary**](DashboardSummary.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getPlatformSchool**
> PlatformSchool getPlatformSchool(schoolId)

Get a school and its default campus (Platform Admin)

Platform operation (ADR-028): does not use school context and ignores X-School-Id if sent; the school is the one in the path. Requires the platform permission SCHOOL_READ; any other caller gets 403 PERMISSION_DENIED. Works for a school in any status. An unknown school id returns 404 NOT_FOUND.

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int schoolId = 789; // int | 

try {
    final response = api.getPlatformSchool(schoolId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->getPlatformSchool: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **schoolId** | **int**|  | 

### Return type

[**PlatformSchool**](PlatformSchool.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getSchoolProfile**
> SchoolProfile getSchoolProfile(xSchoolId)

Get the selected school's profile

Returns the profile of the school selected by X-School-Id. Requires SCHOOL_PROFILE_READ (every school role; ADR-027). The school's postal address is the address of its default campus (see listCampuses); the profile itself has no address.

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.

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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 

### Return type

[**SchoolProfile**](SchoolProfile.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getSection**
> Section getSection(xSchoolId, sectionId)

Get a section

Requires ACADEMIC_STRUCTURE_READ. An id that does not exist or belongs to another school returns the same 404 NOT_FOUND.

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final int sectionId = 789; // int | 

try {
    final response = api.getSection(xSchoolId, sectionId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->getSection: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **sectionId** | **int**|  | 

### Return type

[**Section**](Section.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getSectionPerformance**
> SectionPerformance getSectionPerformance(xSchoolId, sectionId, from, to)

Get section-level assessment and topic performance aggregates

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final int sectionId = 789; // int | 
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **sectionId** | **int**|  | 
 **from** | **Date**|  | [optional] 
 **to** | **Date**|  | [optional] 

### Return type

[**SectionPerformance**](SectionPerformance.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getStudent**
> Student getStudent(xSchoolId, studentId)

Get student profile and current enrollment

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final int studentId = 789; // int | 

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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **studentId** | **int**|  | 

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
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final int studentId = 789; // int | 
final int academicYearId = 789; // int | 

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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **studentId** | **int**|  | 
 **academicYearId** | **int**|  | [optional] 

### Return type

[**AttendanceSummary**](AttendanceSummary.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getStudentProgress**
> StudentProgress getStudentProgress(xSchoolId, studentId, academicYearId)

Get student subject and topic progress from reviewed assessment data

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final int studentId = 789; // int | 
final int academicYearId = 789; // int | 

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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **studentId** | **int**|  | 
 **academicYearId** | **int**|  | [optional] 

### Return type

[**StudentProgress**](StudentProgress.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listAcademicYears**
> AcademicYearPage listAcademicYears(xSchoolId, status, page, size)

List academic years

Paged list of the selected school's academic years, newest first (startsOn descending). Requires ACADEMIC_STRUCTURE_READ (ADR-030).

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final AcademicYearStatus status = ; // AcademicYearStatus | Only years with this status. Omit to list all.
final int page = 56; // int | 
final int size = 56; // int | 

try {
    final response = api.listAcademicYears(xSchoolId, status, page, size);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->listAcademicYears: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **status** | [**AcademicYearStatus**](.md)| Only years with this status. Omit to list all. | [optional] 
 **page** | **int**|  | [optional] [default to 0]
 **size** | **int**|  | [optional] [default to 20]

### Return type

[**AcademicYearPage**](AcademicYearPage.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listAnnouncements**
> AnnouncementPage listAnnouncements(xSchoolId, page, size)

List announcements visible to the authenticated user

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **page** | **int**|  | [optional] [default to 0]
 **size** | **int**|  | [optional] [default to 20]

### Return type

[**AnnouncementPage**](AnnouncementPage.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listAssessments**
> BuiltList<Assessment> listAssessments(xSchoolId, sectionId, status)

List assessments visible to the current user

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final int sectionId = 789; // int | 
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **sectionId** | **int**|  | [optional] 
 **status** | **String**|  | [optional] 

### Return type

[**BuiltList&lt;Assessment&gt;**](Assessment.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listAssignmentSubmissions**
> BuiltList<AssignmentSubmission> listAssignmentSubmissions(xSchoolId, assignmentId, status)

Teacher views submissions for an assignment; students see only their own

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final int assignmentId = 789; // int | 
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **assignmentId** | **int**|  | 
 **status** | **String**|  | [optional] 

### Return type

[**BuiltList&lt;AssignmentSubmission&gt;**](AssignmentSubmission.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listAssignments**
> AssignmentPage listAssignments(xSchoolId, sectionId, status, page, size)

List assignments visible to the current user

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final int sectionId = 789; // int | 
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **sectionId** | **int**|  | [optional] 
 **status** | **String**|  | [optional] 
 **page** | **int**|  | [optional] [default to 0]
 **size** | **int**|  | [optional] [default to 20]

### Return type

[**AssignmentPage**](AssignmentPage.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listAttendanceSessions**
> BuiltList<AttendanceSession> listAttendanceSessions(xSchoolId, sectionId, date, from, to)

List attendance sessions by date and section

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final int sectionId = 789; // int | 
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **sectionId** | **int**|  | [optional] 
 **date** | **Date**|  | [optional] 
 **from** | **Date**|  | [optional] 
 **to** | **Date**|  | [optional] 

### Return type

[**BuiltList&lt;AttendanceSession&gt;**](AttendanceSession.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listCampuses**
> CampusPage listCampuses(xSchoolId, status, page, size)

List the selected school's campuses

Paged list of campuses, sorted with the default campus first, then by code. Requires SCHOOL_PROFILE_READ. A school may have zero campuses (no campus created yet); once one exists, exactly one ACTIVE campus is the default.

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final CampusStatus status = ; // CampusStatus | Only campuses with this status. Omit to list all.
final int page = 56; // int | 
final int size = 56; // int | 

try {
    final response = api.listCampuses(xSchoolId, status, page, size);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->listCampuses: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **status** | [**CampusStatus**](.md)| Only campuses with this status. Omit to list all. | [optional] 
 **page** | **int**|  | [optional] [default to 0]
 **size** | **int**|  | [optional] [default to 20]

### Return type

[**CampusPage**](CampusPage.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listGradeLevels**
> BuiltList<GradeLevel> listGradeLevels(xSchoolId, status)

List the school's grade levels

All grade levels of the selected school, ordered by displayOrder ascending. Requires ACADEMIC_STRUCTURE_READ. Not paged: a school has at most 1000 grade levels (displayOrder 0..999 is unique).

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final GradeLevelStatus status = ; // GradeLevelStatus | Only grade levels with this status. Omit to list all.

try {
    final response = api.listGradeLevels(xSchoolId, status);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->listGradeLevels: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **status** | [**GradeLevelStatus**](.md)| Only grade levels with this status. Omit to list all. | [optional] 

### Return type

[**BuiltList&lt;GradeLevel&gt;**](GradeLevel.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listLearningResources**
> LearningResourcePage listLearningResources(xSchoolId, subjectId, sectionId, page, size)

List published learning resources visible to the user

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final int subjectId = 789; // int | 
final int sectionId = 789; // int | 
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **subjectId** | **int**|  | [optional] 
 **sectionId** | **int**|  | [optional] 
 **page** | **int**|  | [optional] [default to 0]
 **size** | **int**|  | [optional] [default to 20]

### Return type

[**LearningResourcePage**](LearningResourcePage.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listLeaveRequests**
> BuiltList<LeaveRequest> listLeaveRequests(xSchoolId, status)

List leave requests visible to the current user or authorized staff

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **status** | **String**|  | [optional] 

### Return type

[**BuiltList&lt;LeaveRequest&gt;**](LeaveRequest.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listMyTeachingAssignments**
> BuiltList<TeachingAssignment> listMyTeachingAssignments(xSchoolId, academicYearId)

Get teaching assignments for the current teacher

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final int academicYearId = 789; // int | 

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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **academicYearId** | **int**|  | [optional] 

### Return type

[**BuiltList&lt;TeachingAssignment&gt;**](TeachingAssignment.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listNotifications**
> NotificationPage listNotifications(xSchoolId, unreadOnly, page, size)

Get current user's notification inbox

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **unreadOnly** | **bool**|  | [optional] [default to false]
 **page** | **int**|  | [optional] [default to 0]
 **size** | **int**|  | [optional] [default to 20]

### Return type

[**NotificationPage**](NotificationPage.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listPlatformSchools**
> PlatformSchoolPage listPlatformSchools(status, page, size)

List schools (Platform Admin)

Platform operation (ADR-028): does not use school context and ignores X-School-Id if sent. Requires the platform permission SCHOOL_READ; any other caller, including every school role, gets 403 PERMISSION_DENIED. Paged list of all schools in any status, sorted by name, then id. Returns school and default-campus data only; never users, memberships, students or guardians.

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final SchoolStatus status = ; // SchoolStatus | Only schools with this status. Omit to list all.
final int page = 56; // int | 
final int size = 56; // int | 

try {
    final response = api.listPlatformSchools(status, page, size);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->listPlatformSchools: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **status** | [**SchoolStatus**](.md)| Only schools with this status. Omit to list all. | [optional] 
 **page** | **int**|  | [optional] [default to 0]
 **size** | **int**|  | [optional] [default to 20]

### Return type

[**PlatformSchoolPage**](PlatformSchoolPage.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listQuestionBankItems**
> QuestionPage listQuestionBankItems(xSchoolId, subjectId, questionType, difficulty, page, size)

Search approved and draft question-bank items

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final int subjectId = 789; // int | 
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **subjectId** | **int**|  | [optional] 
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
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listQuestionGenerationJobs**
> BuiltList<AiJob> listQuestionGenerationJobs(xSchoolId, status)

List AI generation jobs requested by the current teacher

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **status** | **String**|  | [optional] 

### Return type

[**BuiltList&lt;AiJob&gt;**](AiJob.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listSectionStudents**
> StudentPage listSectionStudents(xSchoolId, sectionId, page, size)

List active students in a section for teacher workflows

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final int sectionId = 789; // int | 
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **sectionId** | **int**|  | 
 **page** | **int**|  | [optional] [default to 0]
 **size** | **int**|  | [optional] [default to 20]

### Return type

[**StudentPage**](StudentPage.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listSections**
> BuiltList<Section> listSections(xSchoolId, academicYearId, gradeLevelId, status)

List the sections of one academic year

Sections of one academic year, ordered by grade displayOrder, then name. Requires ACADEMIC_STRUCTURE_READ. Without `academicYearId` the school's current year is used; if the school has no current year the result is an empty array. An `academicYearId` that does not exist or belongs to another school returns 404 NOT_FOUND. `gradeLevelId` only filters (an unknown id gives an empty array). Not paged: at most 500 sections are returned.

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final int academicYearId = 789; // int | The academic year; defaults to the school's current year.
final int gradeLevelId = 789; // int | Only sections of this grade level.
final SectionStatus status = ; // SectionStatus | Only sections with this status. Omit to list all.

try {
    final response = api.listSections(xSchoolId, academicYearId, gradeLevelId, status);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->listSections: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **academicYearId** | **int**| The academic year; defaults to the school's current year. | [optional] 
 **gradeLevelId** | **int**| Only sections of this grade level. | [optional] 
 **status** | [**SectionStatus**](.md)| Only sections with this status. Omit to list all. | [optional] 

### Return type

[**BuiltList&lt;Section&gt;**](Section.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listStaff**
> StaffPage listStaff(xSchoolId, q, page, size)

Search staff members

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **q** | **String**|  | [optional] 
 **page** | **int**|  | [optional] [default to 0]
 **size** | **int**|  | [optional] [default to 20]

### Return type

[**StaffPage**](StaffPage.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listStudentGuardians**
> BuiltList<Guardian> listStudentGuardians(xSchoolId, studentId)

List guardians linked to a student; visible only to authorized staff and linked guardians

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final int studentId = 789; // int | 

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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **studentId** | **int**|  | 

### Return type

[**BuiltList&lt;Guardian&gt;**](Guardian.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listStudents**
> StudentPage listStudents(xSchoolId, q, sectionId, status, page, size)

Search and list students

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final String q = q_example; // String | 
final int sectionId = 789; // int | 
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **q** | **String**|  | [optional] 
 **sectionId** | **int**|  | [optional] 
 **status** | **String**|  | [optional] 
 **page** | **int**|  | [optional] [default to 0]
 **size** | **int**|  | [optional] [default to 20]

### Return type

[**StudentPage**](StudentPage.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listSubjects**
> BuiltList<Subject> listSubjects(xSchoolId, status)

List the school's subjects

All subjects of the selected school, ordered by code. Requires ACADEMIC_STRUCTURE_READ.

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final SubjectStatus status = ; // SubjectStatus | Only subjects with this status. Omit to list all.

try {
    final response = api.listSubjects(xSchoolId, status);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->listSubjects: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **status** | [**SubjectStatus**](.md)| Only subjects with this status. Omit to list all. | [optional] 

### Return type

[**BuiltList&lt;Subject&gt;**](Subject.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listTeachingAssignments**
> BuiltList<TeachingAssignment> listTeachingAssignments(xSchoolId, academicYearId, sectionId)

List school teaching assignments

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final int academicYearId = 789; // int | 
final int sectionId = 789; // int | 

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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **academicYearId** | **int**|  | [optional] 
 **sectionId** | **int**|  | [optional] 

### Return type

[**BuiltList&lt;TeachingAssignment&gt;**](TeachingAssignment.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **markNotificationRead**
> markNotificationRead(xSchoolId, notificationId)

Mark one notification as read

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final int notificationId = 789; // int | 

try {
    api.markNotificationRead(xSchoolId, notificationId);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->markNotificationRead: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **notificationId** | **int**|  | 

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **publishAssessment**
> Assessment publishAssessment(xSchoolId, assessmentId)

Publish and schedule an assessment

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final int assessmentId = 789; // int | 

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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **assessmentId** | **int**|  | 

### Return type

[**Assessment**](Assessment.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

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
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final int studentId = 789; // int | 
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **studentId** | **int**|  | 
 **studentGuardianLinks** | [**StudentGuardianLinks**](StudentGuardianLinks.md)|  | 

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **reviewAiGeneratedQuestions**
> AiQuestionReviewResult reviewAiGeneratedQuestions(xSchoolId, jobId, aiQuestionReview)

Approve, edit or reject generated question candidates

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final int jobId = 789; // int | 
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **jobId** | **int**|  | 
 **aiQuestionReview** | [**AiQuestionReview**](AiQuestionReview.md)|  | 

### Return type

[**AiQuestionReviewResult**](AiQuestionReviewResult.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **reviewAssignmentSubmission**
> AssignmentSubmission reviewAssignmentSubmission(xSchoolId, assignmentId, submissionId, submissionReview)

Teacher grades and provides feedback on a submission

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final int assignmentId = 789; // int | 
final int submissionId = 789; // int | 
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **assignmentId** | **int**|  | 
 **submissionId** | **int**|  | 
 **submissionReview** | [**SubmissionReview**](SubmissionReview.md)|  | 

### Return type

[**AssignmentSubmission**](AssignmentSubmission.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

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

# **setCurrentAcademicYear**
> AcademicYear setCurrentAcademicYear(xSchoolId, academicYearId, versionedCommand)

Make an academic year the school's current year

Requires ACADEMIC_STRUCTURE_MANAGE. Makes this year current and clears the previous current year in one transaction (at most one current year per school), which also increments the previous year's version. A PLANNED year becomes ACTIVE; the previous current year keeps its status. Setting an ARCHIVED year current returns 409 ACADEMIC_YEAR_STATE_CONFLICT. If the year is already current, returns it unchanged. A stale `version` returns 409 VERSION_CONFLICT; a missing or foreign id returns 404 NOT_FOUND. Returns the whole updated year.

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final int academicYearId = 789; // int | 
final VersionedCommand versionedCommand = ; // VersionedCommand | 

try {
    final response = api.setCurrentAcademicYear(xSchoolId, academicYearId, versionedCommand);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->setCurrentAcademicYear: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **academicYearId** | **int**|  | 
 **versionedCommand** | [**VersionedCommand**](VersionedCommand.md)|  | 

### Return type

[**AcademicYear**](AcademicYear.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **startAssessmentAttempt**
> AssessmentAttempt startAssessmentAttempt(xSchoolId, assessmentId, idempotencyKey)

Start an assessment attempt for the authenticated student

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final int assessmentId = 789; // int | 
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **assessmentId** | **int**|  | 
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
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final int attemptId = 789; // int | 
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **attemptId** | **int**|  | 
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
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final int assignmentId = 789; // int | 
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **assignmentId** | **int**|  | 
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

# **updateAcademicYear**
> AcademicYear updateAcademicYear(xSchoolId, academicYearId, academicYearPatch)

Update an academic year

JSON merge patch (RFC 7396); requires ACADEMIC_STRUCTURE_MANAGE. The body must carry the `version` last read; a stale version returns 409 VERSION_CONFLICT. An id that does not exist or belongs to another school returns the same 404 NOT_FOUND. An ARCHIVED year is read-only: any patch returns 409 ACADEMIC_YEAR_STATE_CONFLICT. The resulting dates must satisfy endsOn > startsOn (400 VALIDATION_FAILED) and must not overlap another non-ARCHIVED year (409 ACADEMIC_YEAR_OVERLAP); a duplicate name returns 409 DUPLICATE_NAME. Returns the whole updated year.

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final int academicYearId = 789; // int | 
final AcademicYearPatch academicYearPatch = ; // AcademicYearPatch | 

try {
    final response = api.updateAcademicYear(xSchoolId, academicYearId, academicYearPatch);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->updateAcademicYear: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **academicYearId** | **int**|  | 
 **academicYearPatch** | [**AcademicYearPatch**](AcademicYearPatch.md)|  | 

### Return type

[**AcademicYear**](AcademicYear.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/merge-patch+json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateCampus**
> Campus updateCampus(xSchoolId, campusId, campusPatch)

Update a campus

JSON merge patch (RFC 7396); requires SCHOOL_PROFILE_MANAGE. The body must carry the `version` last read; a stale version returns 409 VERSION_CONFLICT. A campus id that does not exist or belongs to another school returns the same 404 NOT_FOUND. State rules return 409 CAMPUS_STATE_CONFLICT: deactivating the default campus, deactivating the last ACTIVE campus, setting `isDefault: false` on the default campus (make another campus the default instead), or making an INACTIVE campus the default. Setting `isDefault: true` makes this campus the default and clears the previous default in one transaction, which also increments the previous default's version. Returns the whole updated campus.

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final int campusId = 789; // int | 
final CampusPatch campusPatch = ; // CampusPatch | 

try {
    final response = api.updateCampus(xSchoolId, campusId, campusPatch);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->updateCampus: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **campusId** | **int**|  | 
 **campusPatch** | [**CampusPatch**](CampusPatch.md)|  | 

### Return type

[**Campus**](Campus.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/merge-patch+json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateGradeLevel**
> GradeLevel updateGradeLevel(xSchoolId, gradeLevelId, gradeLevelPatch)

Update a grade level

JSON merge patch (RFC 7396); requires ACADEMIC_STRUCTURE_MANAGE. The body must carry the `version` last read; a stale version returns 409 VERSION_CONFLICT. An id that does not exist or belongs to another school returns the same 404 NOT_FOUND. A displayOrder used by another grade returns 409 DUPLICATE_DISPLAY_ORDER. Deactivating a grade does not change its existing sections; new sections need an ACTIVE grade. Returns the whole updated grade level.

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final int gradeLevelId = 789; // int | 
final GradeLevelPatch gradeLevelPatch = ; // GradeLevelPatch | 

try {
    final response = api.updateGradeLevel(xSchoolId, gradeLevelId, gradeLevelPatch);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->updateGradeLevel: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **gradeLevelId** | **int**|  | 
 **gradeLevelPatch** | [**GradeLevelPatch**](GradeLevelPatch.md)|  | 

### Return type

[**GradeLevel**](GradeLevel.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/merge-patch+json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updatePlatformSchool**
> PlatformSchool updatePlatformSchool(schoolId, platformSchoolPatch)

Update a school's profile or status (Platform Admin)

Platform operation (ADR-028): does not use school context and ignores X-School-Id if sent; the school is the one in the path. JSON merge patch (RFC 7396); requires the platform permission SCHOOL_UPDATE, and also SCHOOL_STATUS_CHANGE when the body contains `status`; any other caller gets 403 PERMISSION_DENIED. The body must carry the `version` last read; a stale version returns 409 VERSION_CONFLICT. The version is the school's, shared with updateSchoolProfile, so an edit by the School Admin also makes this version stale. Profile fields follow the SchoolProfilePatch rules. `status` may move only between ACTIVE and SUSPENDED: setting CLOSED, or changing the status of a CLOSED school, returns 409 SCHOOL_STATE_CONFLICT. Suspension takes effect on each member's next request (ADR-019). One audit row is written per successful change (SCHOOL_PROFILE_UPDATED, SCHOOL_STATUS_CHANGED with `statusReason` as its reason). An unknown school id returns 404 NOT_FOUND. Returns the whole updated school with its default campus.

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int schoolId = 789; // int | 
final PlatformSchoolPatch platformSchoolPatch = ; // PlatformSchoolPatch | 

try {
    final response = api.updatePlatformSchool(schoolId, platformSchoolPatch);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->updatePlatformSchool: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **schoolId** | **int**|  | 
 **platformSchoolPatch** | [**PlatformSchoolPatch**](PlatformSchoolPatch.md)|  | 

### Return type

[**PlatformSchool**](PlatformSchool.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/merge-patch+json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updatePlatformSchoolDefaultCampus**
> PlatformSchool updatePlatformSchoolDefaultCampus(schoolId, platformCampusPatch)

Update a school's default campus name and address (Platform Admin)

Platform operation (ADR-028): does not use school context and ignores X-School-Id if sent; the school is the one in the path. JSON merge patch (RFC 7396) of the default campus name and address only; requires the platform permission SCHOOL_UPDATE; any other caller gets 403 PERMISSION_DENIED. The body must carry the campus `version` last read (PlatformSchool.defaultCampus.version); a stale version returns 409 VERSION_CONFLICT. An unknown school id, or a school without a default campus, returns 404 NOT_FOUND. One CAMPUS_UPDATED audit row is written per successful change. Returns the whole school with its updated default campus.

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int schoolId = 789; // int | 
final PlatformCampusPatch platformCampusPatch = ; // PlatformCampusPatch | 

try {
    final response = api.updatePlatformSchoolDefaultCampus(schoolId, platformCampusPatch);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->updatePlatformSchoolDefaultCampus: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **schoolId** | **int**|  | 
 **platformCampusPatch** | [**PlatformCampusPatch**](PlatformCampusPatch.md)|  | 

### Return type

[**PlatformSchool**](PlatformSchool.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/merge-patch+json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateQuestionBankItem**
> Question updateQuestionBankItem(xSchoolId, questionId, questionPatch)

Edit a question-bank item owned by the school

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final int questionId = 789; // int | 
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **questionId** | **int**|  | 
 **questionPatch** | [**QuestionPatch**](QuestionPatch.md)|  | 

### Return type

[**Question**](Question.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/merge-patch+json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateSchoolProfile**
> SchoolProfile updateSchoolProfile(xSchoolId, schoolProfilePatch)

Update the selected school's editable profile fields

JSON merge patch (RFC 7396) of the editable profile fields; requires SCHOOL_PROFILE_MANAGE (ADR-027). The body must carry the `version` last read; a stale version returns 409 VERSION_CONFLICT. Fields that are not sent stay unchanged. See SchoolProfilePatch for clearing, read-only and unknown fields. One audit row is written per successful change. Returns the whole updated profile with its new version.

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **schoolProfilePatch** | [**SchoolProfilePatch**](SchoolProfilePatch.md)|  | 

### Return type

[**SchoolProfile**](SchoolProfile.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/merge-patch+json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateSection**
> Section updateSection(xSchoolId, sectionId, sectionPatch)

Update a section

JSON merge patch (RFC 7396); requires ACADEMIC_STRUCTURE_MANAGE. The body must carry the `version` last read; a stale version returns 409 VERSION_CONFLICT. An id that does not exist or belongs to another school returns the same 404 NOT_FOUND (also for a foreign campusId). An ARCHIVED section, or any section of an ARCHIVED year, is read-only and returns 409 SECTION_STATE_CONFLICT; moving to an INACTIVE campus returns 409 SECTION_STATE_CONFLICT with a fieldErrors entry for `campusId`. A duplicate name in the same year and grade returns 409 DUPLICATE_NAME. Returns the whole updated section.

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final int sectionId = 789; // int | 
final SectionPatch sectionPatch = ; // SectionPatch | 

try {
    final response = api.updateSection(xSchoolId, sectionId, sectionPatch);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->updateSection: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **sectionId** | **int**|  | 
 **sectionPatch** | [**SectionPatch**](SectionPatch.md)|  | 

### Return type

[**Section**](Section.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/merge-patch+json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateStudent**
> Student updateStudent(xSchoolId, studentId, studentPatch)

Update editable student profile fields

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final int studentId = 789; // int | 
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **studentId** | **int**|  | 
 **studentPatch** | [**StudentPatch**](StudentPatch.md)|  | 

### Return type

[**Student**](Student.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/merge-patch+json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateSubject**
> Subject updateSubject(xSchoolId, subjectId, subjectPatch)

Update a subject

JSON merge patch (RFC 7396); requires SUBJECT_MANAGE, held by SCHOOL_ADMIN and PRINCIPAL (ADR-031). The body must carry the `version` last read; a stale version returns 409 VERSION_CONFLICT. An id that does not exist or belongs to another school returns the same 404 NOT_FOUND. Returns the whole updated subject.

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final int subjectId = 789; // int | 
final SubjectPatch subjectPatch = ; // SubjectPatch | 

try {
    final response = api.updateSubject(xSchoolId, subjectId, subjectPatch);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DefaultApi->updateSubject: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **subjectId** | **int**|  | 
 **subjectPatch** | [**SubjectPatch**](SubjectPatch.md)|  | 

### Return type

[**Subject**](Subject.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/merge-patch+json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **upsertAttendanceRecords**
> AttendanceBulkResult upsertAttendanceRecords(xSchoolId, sessionId, attendanceBulkUpsert, idempotencyKey)

Bulk save attendance records; safe to retry with the same idempotency key

### Example
```dart
import 'package:school_api_client/api.dart';

final api = SchoolApiClient().getDefaultApi();
final int xSchoolId = 789; // int | School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
final int sessionId = 789; // int | 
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
 **xSchoolId** | **int**| School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause. | 
 **sessionId** | **int**|  | 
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

