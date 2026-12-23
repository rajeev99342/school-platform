import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';


/// tests for DefaultApi
void main() {
  final instance = SchoolApiClient().getDefaultApi();

  group(DefaultApi, () {
    // Archive an academic year
    //
    // Requires ACADEMIC_STRUCTURE_MANAGE. Sets the status to ARCHIVED; the year then becomes read-only and stops counting for date overlap. Archiving the current year or an already ARCHIVED year returns 409 ACADEMIC_YEAR_STATE_CONFLICT. Years are never deleted. A stale `version` returns 409 VERSION_CONFLICT; a missing or foreign id returns 404 NOT_FOUND. Returns the whole updated year.
    //
    //Future<AcademicYear> archiveAcademicYear(int xSchoolId, int academicYearId, VersionedCommand versionedCommand) async
    test('test archiveAcademicYear', () async {
      // TODO
    });

    // Archive a section
    //
    // Requires ACADEMIC_STRUCTURE_MANAGE. Sets the status to ARCHIVED; sections are never deleted. Archiving an already ARCHIVED section, or a section of an ARCHIVED year, returns 409 SECTION_STATE_CONFLICT. A stale `version` returns 409 VERSION_CONFLICT; a missing or foreign id returns 404 NOT_FOUND. Returns the whole updated section.
    //
    //Future<Section> archiveSection(int xSchoolId, int sectionId, VersionedCommand versionedCommand) async
    test('test archiveSection', () async {
      // TODO
    });

    // Confirm upload and initiate malware/content checks
    //
    //Future<FileAsset> completeFileUpload(int xSchoolId, int fileId) async
    test('test completeFileUpload', () async {
      // TODO
    });

    // Create an academic year
    //
    // Requires ACADEMIC_STRUCTURE_MANAGE. The new year is PLANNED and not current; use setCurrentAcademicYear to make it current. endsOn must be after startsOn (otherwise 400 VALIDATION_FAILED with a fieldErrors entry for `endsOn`). A name already used in the school (case-insensitively, including by an ARCHIVED year) returns 409 DUPLICATE_NAME with a fieldErrors entry for `name`. A date range that overlaps another non-ARCHIVED year of the school returns 409 ACADEMIC_YEAR_OVERLAP with fieldErrors entries for `startsOn` and `endsOn`.
    //
    //Future<AcademicYear> createAcademicYear(int xSchoolId, AcademicYearCreate academicYearCreate) async
    test('test createAcademicYear', () async {
      // TODO
    });

    // Create a school or section announcement
    //
    //Future<Announcement> createAnnouncement(int xSchoolId, AnnouncementCreate announcementCreate) async
    test('test createAnnouncement', () async {
      // TODO
    });

    // Create a draft assessment from approved question-bank items
    //
    //Future<Assessment> createAssessment(int xSchoolId, AssessmentCreate assessmentCreate) async
    test('test createAssessment', () async {
      // TODO
    });

    // Create an assignment for an assigned class and subject
    //
    //Future<Assignment> createAssignment(int xSchoolId, AssignmentCreate assignmentCreate) async
    test('test createAssignment', () async {
      // TODO
    });

    // Open a draft attendance session
    //
    //Future<AttendanceSession> createAttendanceSession(int xSchoolId, AttendanceSessionCreate attendanceSessionCreate, { String idempotencyKey }) async
    test('test createAttendanceSession', () async {
      // TODO
    });

    // Create a campus
    //
    // Requires SCHOOL_PROFILE_MANAGE. The new campus is ACTIVE. The school's first campus always becomes the default, whatever `isDefault` says. With `isDefault: true` on a later campus, the new campus becomes the default and the previous default stops being the default, in one transaction. A code already used in the school (including by an INACTIVE campus, because codes stay reserved) returns 409 DUPLICATE_CODE with a fieldErrors entry for `code`; retrying a create that already succeeded therefore returns 409 DUPLICATE_CODE rather than a second campus.
    //
    //Future<Campus> createCampus(int xSchoolId, CampusCreate campusCreate) async
    test('test createCampus', () async {
      // TODO
    });

    // Create a short-lived signed upload URL for an allowed file
    //
    //Future<FileUploadIntent> createFileUploadIntent(int xSchoolId, FileUploadIntentRequest fileUploadIntentRequest) async
    test('test createFileUploadIntent', () async {
      // TODO
    });

    // Create a grade level
    //
    // Requires ACADEMIC_STRUCTURE_MANAGE. The new grade level is ACTIVE. A code already used in the school (case-insensitively, including by an INACTIVE grade) returns 409 DUPLICATE_CODE with a fieldErrors entry for `code`. A displayOrder already used in the school returns 409 DUPLICATE_DISPLAY_ORDER with a fieldErrors entry for `displayOrder`.
    //
    //Future<GradeLevel> createGradeLevel(int xSchoolId, GradeLevelCreate gradeLevelCreate) async
    test('test createGradeLevel', () async {
      // TODO
    });

    // Create guardian contact record
    //
    //Future<Guardian> createGuardian(int xSchoolId, GuardianCreate guardianCreate) async
    test('test createGuardian', () async {
      // TODO
    });

    // Create a resource referencing an uploaded file or approved URL
    //
    //Future<LearningResource> createLearningResource(int xSchoolId, LearningResourceCreate learningResourceCreate) async
    test('test createLearningResource', () async {
      // TODO
    });

    // Parent or authorized student requests leave
    //
    //Future<LeaveRequest> createLeaveRequest(int xSchoolId, LeaveRequestCreate leaveRequestCreate) async
    test('test createLeaveRequest', () async {
      // TODO
    });

    // Create a school and its default campus (Platform Admin)
    //
    // Platform operation (ADR-028): does not use school context and ignores X-School-Id if sent. Requires the platform permission SCHOOL_CREATE; any other caller gets 403 PERMISSION_DENIED. Creates the school (status ACTIVE, defaultLanguage `en`, a temporary code `TMP-` plus 8 characters) and its default campus (code MAIN, name \"Main campus\", ACTIVE, default, with the address sent) in one transaction, with the SCHOOL_CREATED and CAMPUS_CREATED audit rows; any failure creates nothing. In the unlikely event of a temporary-code collision the response is 409 DUPLICATE_CODE with a fieldErrors entry for `code`; retry the request. There is no Idempotency-Key in this version: retrying a create that already succeeded creates a second school, so clients must not resubmit while a create is in flight. Returns the new school with its default campus.
    //
    //Future<PlatformSchool> createPlatformSchool(PlatformSchoolCreate platformSchoolCreate) async
    test('test createPlatformSchool', () async {
      // TODO
    });

    // Create a teacher-authored question-bank item
    //
    //Future<Question> createQuestionBankItem(int xSchoolId, QuestionCreate questionCreate) async
    test('test createQuestionBankItem', () async {
      // TODO
    });

    // Queue AI question generation from a teacher-approved resource
    //
    //Future<AiJob> createQuestionGenerationJob(int xSchoolId, QuestionGenerationRequest questionGenerationRequest, { String idempotencyKey }) async
    test('test createQuestionGenerationJob', () async {
      // TODO
    });

    // Create a class section in an academic year
    //
    // Requires ACADEMIC_STRUCTURE_MANAGE. The new section is ACTIVE. academicYearId, gradeLevelId and campusId must belong to the selected school; any id that does not exist or belongs to another school returns the same 404 NOT_FOUND. An ARCHIVED year, an INACTIVE grade level or an INACTIVE campus returns 409 SECTION_STATE_CONFLICT with a fieldErrors entry for the offending field. A name already used by a section of the same year and grade (case-insensitively, including ARCHIVED sections) returns 409 DUPLICATE_NAME with a fieldErrors entry for `name`.
    //
    //Future<Section> createSection(int xSchoolId, SectionCreate sectionCreate) async
    test('test createSection', () async {
      // TODO
    });

    // Create staff profile and optional user invitation
    //
    //Future<Staff> createStaff(int xSchoolId, StaffCreate staffCreate) async
    test('test createStaff', () async {
      // TODO
    });

    // Register a student
    //
    //Future<Student> createStudent(int xSchoolId, StudentCreate studentCreate, { String idempotencyKey }) async
    test('test createStudent', () async {
      // TODO
    });

    // Create a subject
    //
    // Requires SUBJECT_MANAGE, held by SCHOOL_ADMIN and PRINCIPAL (ADR-031). The new subject is ACTIVE. A code already used in the school (case-insensitively, including by an INACTIVE subject) returns 409 DUPLICATE_CODE with a fieldErrors entry for `code`.
    //
    //Future<Subject> createSubject(int xSchoolId, SubjectCreate subjectCreate) async
    test('test createSubject', () async {
      // TODO
    });

    // Assign a teacher to a section and subject
    //
    //Future<TeachingAssignment> createTeachingAssignment(int xSchoolId, TeachingAssignmentCreate teachingAssignmentCreate) async
    test('test createTeachingAssignment', () async {
      // TODO
    });

    // Approve or reject a leave request
    //
    //Future<LeaveRequest> decideLeaveRequest(int xSchoolId, int leaveRequestId, LeaveDecision leaveDecision) async
    test('test decideLeaveRequest', () async {
      // TODO
    });

    // Enroll or promote a student into a section for an academic year
    //
    //Future<Enrollment> enrollStudent(int xSchoolId, EnrollmentCreate enrollmentCreate) async
    test('test enrollStudent', () async {
      // TODO
    });

    // Finalize a teacher-reviewed attendance session
    //
    //Future<AttendanceSession> finalizeAttendance(int xSchoolId, int sessionId) async
    test('test finalizeAttendance', () async {
      // TODO
    });

    // Set the selected school's permanent code (once)
    //
    // Replaces the school's temporary code with the permanent code chosen by the Principal (ADR-029). Requires SCHOOL_CODE_FINALIZE, held only by PRINCIPAL; every other role, including School Admin, gets 403 PERMISSION_DENIED. The code can be set only once: any later attempt, even with the same code, returns 409 SCHOOL_CODE_STATE_CONFLICT, which is checked before uniqueness. An invalid code (see SchoolCodeFinalization) returns 400 VALIDATION_FAILED with a fieldErrors entry for `code`; the server never trims or changes the case of the code. A code already used by another school, in any letter case, returns 409 DUPLICATE_CODE with a fieldErrors entry for `code`. The body must carry the school `version` last read (SchoolProfile.version, shared with updateSchoolProfile); a stale version returns 409 VERSION_CONFLICT. One SCHOOL_CODE_FINALIZED audit row is written in the same transaction. There is no code-availability endpoint. Returns the whole updated profile with its new code, `codeFinalizedAt` and new version.
    //
    //Future<SchoolProfile> finalizeSchoolCode(int xSchoolId, SchoolCodeFinalization schoolCodeFinalization) async
    test('test finalizeSchoolCode', () async {
      // TODO
    });

    // Get an academic year
    //
    // Requires ACADEMIC_STRUCTURE_READ. An id that does not exist or belongs to another school returns the same 404 NOT_FOUND.
    //
    //Future<AcademicYear> getAcademicYear(int xSchoolId, int academicYearId) async
    test('test getAcademicYear', () async {
      // TODO
    });

    // Get AI job progress and generated draft candidates
    //
    //Future<AiJob> getAiJob(int xSchoolId, int jobId) async
    test('test getAiJob', () async {
      // TODO
    });

    // Get authenticated user and active school memberships
    //
    // Callable before a school is chosen: this endpoint does not use school context and ignores X-School-Id if sent. Returns only the caller's ACTIVE memberships of ACTIVE schools. Clients use the list to pick a school context for subsequent requests. Role codes in the response are informational for UX only; the backend remains authoritative for authorization.
    //
    //Future<CurrentUser> getCurrentUser() async
    test('test getCurrentUser', () async {
      // TODO
    });

    // Get role-aware dashboard summary
    //
    //Future<DashboardSummary> getDashboard(int xSchoolId) async
    test('test getDashboard', () async {
      // TODO
    });

    // Get a school and its default campus (Platform Admin)
    //
    // Platform operation (ADR-028): does not use school context and ignores X-School-Id if sent; the school is the one in the path. Requires the platform permission SCHOOL_READ; any other caller gets 403 PERMISSION_DENIED. Works for a school in any status. An unknown school id returns 404 NOT_FOUND.
    //
    //Future<PlatformSchool> getPlatformSchool(int schoolId) async
    test('test getPlatformSchool', () async {
      // TODO
    });

    // Get the selected school's profile
    //
    // Returns the profile of the school selected by X-School-Id. Requires SCHOOL_PROFILE_READ (every school role; ADR-027). The school's postal address is the address of its default campus (see listCampuses); the profile itself has no address.
    //
    //Future<SchoolProfile> getSchoolProfile(int xSchoolId) async
    test('test getSchoolProfile', () async {
      // TODO
    });

    // Get a section
    //
    // Requires ACADEMIC_STRUCTURE_READ. An id that does not exist or belongs to another school returns the same 404 NOT_FOUND.
    //
    //Future<Section> getSection(int xSchoolId, int sectionId) async
    test('test getSection', () async {
      // TODO
    });

    // Get section-level assessment and topic performance aggregates
    //
    //Future<SectionPerformance> getSectionPerformance(int xSchoolId, int sectionId, { Date from, Date to }) async
    test('test getSectionPerformance', () async {
      // TODO
    });

    // Get student profile and current enrollment
    //
    //Future<Student> getStudent(int xSchoolId, int studentId) async
    test('test getStudent', () async {
      // TODO
    });

    // Get attendance percentage and date-wise history
    //
    //Future<AttendanceSummary> getStudentAttendanceSummary(int xSchoolId, int studentId, { int academicYearId }) async
    test('test getStudentAttendanceSummary', () async {
      // TODO
    });

    // Get student subject and topic progress from reviewed assessment data
    //
    //Future<StudentProgress> getStudentProgress(int xSchoolId, int studentId, { int academicYearId }) async
    test('test getStudentProgress', () async {
      // TODO
    });

    // List academic years
    //
    // Paged list of the selected school's academic years, newest first (startsOn descending). Requires ACADEMIC_STRUCTURE_READ (ADR-030).
    //
    //Future<AcademicYearPage> listAcademicYears(int xSchoolId, { AcademicYearStatus status, int page, int size }) async
    test('test listAcademicYears', () async {
      // TODO
    });

    // List announcements visible to the authenticated user
    //
    //Future<AnnouncementPage> listAnnouncements(int xSchoolId, { int page, int size }) async
    test('test listAnnouncements', () async {
      // TODO
    });

    // List assessments visible to the current user
    //
    //Future<BuiltList<Assessment>> listAssessments(int xSchoolId, { int sectionId, String status }) async
    test('test listAssessments', () async {
      // TODO
    });

    // Teacher views submissions for an assignment; students see only their own
    //
    //Future<BuiltList<AssignmentSubmission>> listAssignmentSubmissions(int xSchoolId, int assignmentId, { String status }) async
    test('test listAssignmentSubmissions', () async {
      // TODO
    });

    // List assignments visible to the current user
    //
    //Future<AssignmentPage> listAssignments(int xSchoolId, { int sectionId, String status, int page, int size }) async
    test('test listAssignments', () async {
      // TODO
    });

    // List attendance sessions by date and section
    //
    //Future<BuiltList<AttendanceSession>> listAttendanceSessions(int xSchoolId, { int sectionId, Date date, Date from, Date to }) async
    test('test listAttendanceSessions', () async {
      // TODO
    });

    // List the selected school's campuses
    //
    // Paged list of campuses, sorted with the default campus first, then by code. Requires SCHOOL_PROFILE_READ. A school may have zero campuses (no campus created yet); once one exists, exactly one ACTIVE campus is the default.
    //
    //Future<CampusPage> listCampuses(int xSchoolId, { CampusStatus status, int page, int size }) async
    test('test listCampuses', () async {
      // TODO
    });

    // List the school's grade levels
    //
    // All grade levels of the selected school, ordered by displayOrder ascending. Requires ACADEMIC_STRUCTURE_READ. Not paged: a school has at most 1000 grade levels (displayOrder 0..999 is unique).
    //
    //Future<BuiltList<GradeLevel>> listGradeLevels(int xSchoolId, { GradeLevelStatus status }) async
    test('test listGradeLevels', () async {
      // TODO
    });

    // List published learning resources visible to the user
    //
    //Future<LearningResourcePage> listLearningResources(int xSchoolId, { int subjectId, int sectionId, int page, int size }) async
    test('test listLearningResources', () async {
      // TODO
    });

    // List leave requests visible to the current user or authorized staff
    //
    //Future<BuiltList<LeaveRequest>> listLeaveRequests(int xSchoolId, { String status }) async
    test('test listLeaveRequests', () async {
      // TODO
    });

    // Get teaching assignments for the current teacher
    //
    //Future<BuiltList<TeachingAssignment>> listMyTeachingAssignments(int xSchoolId, { int academicYearId }) async
    test('test listMyTeachingAssignments', () async {
      // TODO
    });

    // Get current user's notification inbox
    //
    //Future<NotificationPage> listNotifications(int xSchoolId, { bool unreadOnly, int page, int size }) async
    test('test listNotifications', () async {
      // TODO
    });

    // List schools (Platform Admin)
    //
    // Platform operation (ADR-028): does not use school context and ignores X-School-Id if sent. Requires the platform permission SCHOOL_READ; any other caller, including every school role, gets 403 PERMISSION_DENIED. Paged list of all schools in any status, sorted by name, then id. Returns school and default-campus data only; never users, memberships, students or guardians.
    //
    //Future<PlatformSchoolPage> listPlatformSchools({ SchoolStatus status, int page, int size }) async
    test('test listPlatformSchools', () async {
      // TODO
    });

    // Search approved and draft question-bank items
    //
    //Future<QuestionPage> listQuestionBankItems(int xSchoolId, { int subjectId, String questionType, String difficulty, int page, int size }) async
    test('test listQuestionBankItems', () async {
      // TODO
    });

    // List AI generation jobs requested by the current teacher
    //
    //Future<BuiltList<AiJob>> listQuestionGenerationJobs(int xSchoolId, { String status }) async
    test('test listQuestionGenerationJobs', () async {
      // TODO
    });

    // List active students in a section for teacher workflows
    //
    //Future<StudentPage> listSectionStudents(int xSchoolId, int sectionId, { int page, int size }) async
    test('test listSectionStudents', () async {
      // TODO
    });

    // List the sections of one academic year
    //
    // Sections of one academic year, ordered by grade displayOrder, then name. Requires ACADEMIC_STRUCTURE_READ. Without `academicYearId` the school's current year is used; if the school has no current year the result is an empty array. An `academicYearId` that does not exist or belongs to another school returns 404 NOT_FOUND. `gradeLevelId` only filters (an unknown id gives an empty array). Not paged: at most 500 sections are returned.
    //
    //Future<BuiltList<Section>> listSections(int xSchoolId, { int academicYearId, int gradeLevelId, SectionStatus status }) async
    test('test listSections', () async {
      // TODO
    });

    // Search staff members
    //
    //Future<StaffPage> listStaff(int xSchoolId, { String q, int page, int size }) async
    test('test listStaff', () async {
      // TODO
    });

    // List guardians linked to a student; visible only to authorized staff and linked guardians
    //
    //Future<BuiltList<Guardian>> listStudentGuardians(int xSchoolId, int studentId) async
    test('test listStudentGuardians', () async {
      // TODO
    });

    // Search and list students
    //
    //Future<StudentPage> listStudents(int xSchoolId, { String q, int sectionId, String status, int page, int size }) async
    test('test listStudents', () async {
      // TODO
    });

    // List the school's subjects
    //
    // All subjects of the selected school, ordered by code. Requires ACADEMIC_STRUCTURE_READ.
    //
    //Future<BuiltList<Subject>> listSubjects(int xSchoolId, { SubjectStatus status }) async
    test('test listSubjects', () async {
      // TODO
    });

    // List school teaching assignments
    //
    //Future<BuiltList<TeachingAssignment>> listTeachingAssignments(int xSchoolId, { int academicYearId, int sectionId }) async
    test('test listTeachingAssignments', () async {
      // TODO
    });

    // Mark one notification as read
    //
    //Future markNotificationRead(int xSchoolId, int notificationId) async
    test('test markNotificationRead', () async {
      // TODO
    });

    // Publish and schedule an assessment
    //
    //Future<Assessment> publishAssessment(int xSchoolId, int assessmentId) async
    test('test publishAssessment', () async {
      // TODO
    });

    // Register an FCM device token for the authenticated user
    //
    //Future registerDevice(DeviceRegistration deviceRegistration) async
    test('test registerDevice', () async {
      // TODO
    });

    // Replace guardian links and communication permissions
    //
    //Future replaceStudentGuardians(int xSchoolId, int studentId, StudentGuardianLinks studentGuardianLinks) async
    test('test replaceStudentGuardians', () async {
      // TODO
    });

    // Approve, edit or reject generated question candidates
    //
    //Future<AiQuestionReviewResult> reviewAiGeneratedQuestions(int xSchoolId, int jobId, AiQuestionReview aiQuestionReview) async
    test('test reviewAiGeneratedQuestions', () async {
      // TODO
    });

    // Teacher grades and provides feedback on a submission
    //
    //Future<AssignmentSubmission> reviewAssignmentSubmission(int xSchoolId, int assignmentId, int submissionId, SubmissionReview submissionReview) async
    test('test reviewAssignmentSubmission', () async {
      // TODO
    });

    // Revoke the current device token
    //
    //Future revokeDevice(DeviceRevocation deviceRevocation) async
    test('test revokeDevice', () async {
      // TODO
    });

    // Make an academic year the school's current year
    //
    // Requires ACADEMIC_STRUCTURE_MANAGE. Makes this year current and clears the previous current year in one transaction (at most one current year per school), which also increments the previous year's version. A PLANNED year becomes ACTIVE; the previous current year keeps its status. Setting an ARCHIVED year current returns 409 ACADEMIC_YEAR_STATE_CONFLICT. If the year is already current, returns it unchanged. A stale `version` returns 409 VERSION_CONFLICT; a missing or foreign id returns 404 NOT_FOUND. Returns the whole updated year.
    //
    //Future<AcademicYear> setCurrentAcademicYear(int xSchoolId, int academicYearId, VersionedCommand versionedCommand) async
    test('test setCurrentAcademicYear', () async {
      // TODO
    });

    // Start an assessment attempt for the authenticated student
    //
    //Future<AssessmentAttempt> startAssessmentAttempt(int xSchoolId, int assessmentId, { String idempotencyKey }) async
    test('test startAssessmentAttempt', () async {
      // TODO
    });

    // Submit answers and finalize a student assessment attempt
    //
    //Future<AssessmentAttempt> submitAssessmentAttempt(int xSchoolId, int attemptId, AssessmentAttemptSubmit assessmentAttemptSubmit, { String idempotencyKey }) async
    test('test submitAssessmentAttempt', () async {
      // TODO
    });

    // Submit or resubmit assignment work as the authenticated student
    //
    //Future<AssignmentSubmission> submitAssignment(int xSchoolId, int assignmentId, AssignmentSubmissionCreate assignmentSubmissionCreate, { String idempotencyKey }) async
    test('test submitAssignment', () async {
      // TODO
    });

    // Update an academic year
    //
    // JSON merge patch (RFC 7396); requires ACADEMIC_STRUCTURE_MANAGE. The body must carry the `version` last read; a stale version returns 409 VERSION_CONFLICT. An id that does not exist or belongs to another school returns the same 404 NOT_FOUND. An ARCHIVED year is read-only: any patch returns 409 ACADEMIC_YEAR_STATE_CONFLICT. The resulting dates must satisfy endsOn > startsOn (400 VALIDATION_FAILED) and must not overlap another non-ARCHIVED year (409 ACADEMIC_YEAR_OVERLAP); a duplicate name returns 409 DUPLICATE_NAME. Returns the whole updated year.
    //
    //Future<AcademicYear> updateAcademicYear(int xSchoolId, int academicYearId, AcademicYearPatch academicYearPatch) async
    test('test updateAcademicYear', () async {
      // TODO
    });

    // Update a campus
    //
    // JSON merge patch (RFC 7396); requires SCHOOL_PROFILE_MANAGE. The body must carry the `version` last read; a stale version returns 409 VERSION_CONFLICT. A campus id that does not exist or belongs to another school returns the same 404 NOT_FOUND. State rules return 409 CAMPUS_STATE_CONFLICT: deactivating the default campus, deactivating the last ACTIVE campus, setting `isDefault: false` on the default campus (make another campus the default instead), or making an INACTIVE campus the default. Setting `isDefault: true` makes this campus the default and clears the previous default in one transaction, which also increments the previous default's version. Returns the whole updated campus.
    //
    //Future<Campus> updateCampus(int xSchoolId, int campusId, CampusPatch campusPatch) async
    test('test updateCampus', () async {
      // TODO
    });

    // Update a grade level
    //
    // JSON merge patch (RFC 7396); requires ACADEMIC_STRUCTURE_MANAGE. The body must carry the `version` last read; a stale version returns 409 VERSION_CONFLICT. An id that does not exist or belongs to another school returns the same 404 NOT_FOUND. A displayOrder used by another grade returns 409 DUPLICATE_DISPLAY_ORDER. Deactivating a grade does not change its existing sections; new sections need an ACTIVE grade. Returns the whole updated grade level.
    //
    //Future<GradeLevel> updateGradeLevel(int xSchoolId, int gradeLevelId, GradeLevelPatch gradeLevelPatch) async
    test('test updateGradeLevel', () async {
      // TODO
    });

    // Update a school's profile or status (Platform Admin)
    //
    // Platform operation (ADR-028): does not use school context and ignores X-School-Id if sent; the school is the one in the path. JSON merge patch (RFC 7396); requires the platform permission SCHOOL_UPDATE, and also SCHOOL_STATUS_CHANGE when the body contains `status`; any other caller gets 403 PERMISSION_DENIED. The body must carry the `version` last read; a stale version returns 409 VERSION_CONFLICT. The version is the school's, shared with updateSchoolProfile, so an edit by the School Admin also makes this version stale. Profile fields follow the SchoolProfilePatch rules. `status` may move only between ACTIVE and SUSPENDED: setting CLOSED, or changing the status of a CLOSED school, returns 409 SCHOOL_STATE_CONFLICT. Suspension takes effect on each member's next request (ADR-019). One audit row is written per successful change (SCHOOL_PROFILE_UPDATED, SCHOOL_STATUS_CHANGED with `statusReason` as its reason). An unknown school id returns 404 NOT_FOUND. Returns the whole updated school with its default campus.
    //
    //Future<PlatformSchool> updatePlatformSchool(int schoolId, PlatformSchoolPatch platformSchoolPatch) async
    test('test updatePlatformSchool', () async {
      // TODO
    });

    // Update a school's default campus name and address (Platform Admin)
    //
    // Platform operation (ADR-028): does not use school context and ignores X-School-Id if sent; the school is the one in the path. JSON merge patch (RFC 7396) of the default campus name and address only; requires the platform permission SCHOOL_UPDATE; any other caller gets 403 PERMISSION_DENIED. The body must carry the campus `version` last read (PlatformSchool.defaultCampus.version); a stale version returns 409 VERSION_CONFLICT. An unknown school id, or a school without a default campus, returns 404 NOT_FOUND. One CAMPUS_UPDATED audit row is written per successful change. Returns the whole school with its updated default campus.
    //
    //Future<PlatformSchool> updatePlatformSchoolDefaultCampus(int schoolId, PlatformCampusPatch platformCampusPatch) async
    test('test updatePlatformSchoolDefaultCampus', () async {
      // TODO
    });

    // Edit a question-bank item owned by the school
    //
    //Future<Question> updateQuestionBankItem(int xSchoolId, int questionId, QuestionPatch questionPatch) async
    test('test updateQuestionBankItem', () async {
      // TODO
    });

    // Update the selected school's editable profile fields
    //
    // JSON merge patch (RFC 7396) of the editable profile fields; requires SCHOOL_PROFILE_MANAGE (ADR-027). The body must carry the `version` last read; a stale version returns 409 VERSION_CONFLICT. Fields that are not sent stay unchanged. See SchoolProfilePatch for clearing, read-only and unknown fields. One audit row is written per successful change. Returns the whole updated profile with its new version.
    //
    //Future<SchoolProfile> updateSchoolProfile(int xSchoolId, SchoolProfilePatch schoolProfilePatch) async
    test('test updateSchoolProfile', () async {
      // TODO
    });

    // Update a section
    //
    // JSON merge patch (RFC 7396); requires ACADEMIC_STRUCTURE_MANAGE. The body must carry the `version` last read; a stale version returns 409 VERSION_CONFLICT. An id that does not exist or belongs to another school returns the same 404 NOT_FOUND (also for a foreign campusId). An ARCHIVED section, or any section of an ARCHIVED year, is read-only and returns 409 SECTION_STATE_CONFLICT; moving to an INACTIVE campus returns 409 SECTION_STATE_CONFLICT with a fieldErrors entry for `campusId`. A duplicate name in the same year and grade returns 409 DUPLICATE_NAME. Returns the whole updated section.
    //
    //Future<Section> updateSection(int xSchoolId, int sectionId, SectionPatch sectionPatch) async
    test('test updateSection', () async {
      // TODO
    });

    // Update editable student profile fields
    //
    //Future<Student> updateStudent(int xSchoolId, int studentId, StudentPatch studentPatch) async
    test('test updateStudent', () async {
      // TODO
    });

    // Update a subject
    //
    // JSON merge patch (RFC 7396); requires SUBJECT_MANAGE, held by SCHOOL_ADMIN and PRINCIPAL (ADR-031). The body must carry the `version` last read; a stale version returns 409 VERSION_CONFLICT. An id that does not exist or belongs to another school returns the same 404 NOT_FOUND. Returns the whole updated subject.
    //
    //Future<Subject> updateSubject(int xSchoolId, int subjectId, SubjectPatch subjectPatch) async
    test('test updateSubject', () async {
      // TODO
    });

    // Bulk save attendance records; safe to retry with the same idempotency key
    //
    //Future<AttendanceBulkResult> upsertAttendanceRecords(int xSchoolId, int sessionId, AttendanceBulkUpsert attendanceBulkUpsert, { String idempotencyKey }) async
    test('test upsertAttendanceRecords', () async {
      // TODO
    });

  });
}
