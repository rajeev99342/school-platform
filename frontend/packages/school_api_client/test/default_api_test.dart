import 'package:test/test.dart';
import 'package:school_api_client/school_api_client.dart';


/// tests for DefaultApi
void main() {
  final instance = SchoolApiClient().getDefaultApi();

  group(DefaultApi, () {
    // Confirm upload and initiate malware/content checks
    //
    //Future<FileAsset> completeFileUpload(String xSchoolId, String fileId) async
    test('test completeFileUpload', () async {
      // TODO
    });

    // Create an academic year
    //
    //Future<AcademicYear> createAcademicYear(String xSchoolId, AcademicYearCreate academicYearCreate) async
    test('test createAcademicYear', () async {
      // TODO
    });

    // Create a school or section announcement
    //
    //Future<Announcement> createAnnouncement(String xSchoolId, AnnouncementCreate announcementCreate) async
    test('test createAnnouncement', () async {
      // TODO
    });

    // Create a draft assessment from approved question-bank items
    //
    //Future<Assessment> createAssessment(String xSchoolId, AssessmentCreate assessmentCreate) async
    test('test createAssessment', () async {
      // TODO
    });

    // Create an assignment for an assigned class and subject
    //
    //Future<Assignment> createAssignment(String xSchoolId, AssignmentCreate assignmentCreate) async
    test('test createAssignment', () async {
      // TODO
    });

    // Open a draft attendance session
    //
    //Future<AttendanceSession> createAttendanceSession(String xSchoolId, AttendanceSessionCreate attendanceSessionCreate, { String idempotencyKey }) async
    test('test createAttendanceSession', () async {
      // TODO
    });

    // Create a campus
    //
    //Future<Campus> createCampus(String xSchoolId, CampusCreate campusCreate) async
    test('test createCampus', () async {
      // TODO
    });

    // Create a short-lived signed upload URL for an allowed file
    //
    //Future<FileUploadIntent> createFileUploadIntent(String xSchoolId, FileUploadIntentRequest fileUploadIntentRequest) async
    test('test createFileUploadIntent', () async {
      // TODO
    });

    // Create a grade level
    //
    //Future<GradeLevel> createGradeLevel(String xSchoolId, GradeLevelCreate gradeLevelCreate) async
    test('test createGradeLevel', () async {
      // TODO
    });

    // Create guardian contact record
    //
    //Future<Guardian> createGuardian(String xSchoolId, GuardianCreate guardianCreate) async
    test('test createGuardian', () async {
      // TODO
    });

    // Create a resource referencing an uploaded file or approved URL
    //
    //Future<LearningResource> createLearningResource(String xSchoolId, LearningResourceCreate learningResourceCreate) async
    test('test createLearningResource', () async {
      // TODO
    });

    // Parent or authorized student requests leave
    //
    //Future<LeaveRequest> createLeaveRequest(String xSchoolId, LeaveRequestCreate leaveRequestCreate) async
    test('test createLeaveRequest', () async {
      // TODO
    });

    // Create a teacher-authored question-bank item
    //
    //Future<Question> createQuestionBankItem(String xSchoolId, QuestionCreate questionCreate) async
    test('test createQuestionBankItem', () async {
      // TODO
    });

    // Queue AI question generation from a teacher-approved resource
    //
    //Future<AiJob> createQuestionGenerationJob(String xSchoolId, QuestionGenerationRequest questionGenerationRequest, { String idempotencyKey }) async
    test('test createQuestionGenerationJob', () async {
      // TODO
    });

    // Create a class section
    //
    //Future<Section> createSection(String xSchoolId, SectionCreate sectionCreate) async
    test('test createSection', () async {
      // TODO
    });

    // Create staff profile and optional user invitation
    //
    //Future<Staff> createStaff(String xSchoolId, StaffCreate staffCreate) async
    test('test createStaff', () async {
      // TODO
    });

    // Register a student
    //
    //Future<Student> createStudent(String xSchoolId, StudentCreate studentCreate, { String idempotencyKey }) async
    test('test createStudent', () async {
      // TODO
    });

    // Create a subject
    //
    //Future<Subject> createSubject(String xSchoolId, SubjectCreate subjectCreate) async
    test('test createSubject', () async {
      // TODO
    });

    // Assign a teacher to a section and subject
    //
    //Future<TeachingAssignment> createTeachingAssignment(String xSchoolId, TeachingAssignmentCreate teachingAssignmentCreate) async
    test('test createTeachingAssignment', () async {
      // TODO
    });

    // Approve or reject a leave request
    //
    //Future<LeaveRequest> decideLeaveRequest(String xSchoolId, String leaveRequestId, LeaveDecision leaveDecision) async
    test('test decideLeaveRequest', () async {
      // TODO
    });

    // Enroll or promote a student into a section for an academic year
    //
    //Future<Enrollment> enrollStudent(String xSchoolId, EnrollmentCreate enrollmentCreate) async
    test('test enrollStudent', () async {
      // TODO
    });

    // Finalize a teacher-reviewed attendance session
    //
    //Future<AttendanceSession> finalizeAttendance(String xSchoolId, String sessionId) async
    test('test finalizeAttendance', () async {
      // TODO
    });

    // Get AI job progress and generated draft candidates
    //
    //Future<AiJob> getAiJob(String xSchoolId, String jobId) async
    test('test getAiJob', () async {
      // TODO
    });

    // Get authenticated user and active school memberships
    //
    // Callable before a school is chosen: this endpoint does not accept X-School-Id. Returns only the caller's ACTIVE memberships of ACTIVE schools. Clients use the list to pick a school context for subsequent requests. Role codes in the response are informational for UX only; the backend remains authoritative for authorization.
    //
    //Future<CurrentUser> getCurrentUser() async
    test('test getCurrentUser', () async {
      // TODO
    });

    // Get role-aware dashboard summary
    //
    //Future<DashboardSummary> getDashboard(String xSchoolId) async
    test('test getDashboard', () async {
      // TODO
    });

    // Get school profile and settings visible to the current user
    //
    //Future<SchoolProfile> getSchoolProfile(String xSchoolId) async
    test('test getSchoolProfile', () async {
      // TODO
    });

    // Get section-level assessment and topic performance aggregates
    //
    //Future<SectionPerformance> getSectionPerformance(String xSchoolId, String sectionId, { Date from, Date to }) async
    test('test getSectionPerformance', () async {
      // TODO
    });

    // Get student profile and current enrollment
    //
    //Future<Student> getStudent(String xSchoolId, String studentId) async
    test('test getStudent', () async {
      // TODO
    });

    // Get attendance percentage and date-wise history
    //
    //Future<AttendanceSummary> getStudentAttendanceSummary(String xSchoolId, String studentId, { String academicYearId }) async
    test('test getStudentAttendanceSummary', () async {
      // TODO
    });

    // Get student subject and topic progress from reviewed assessment data
    //
    //Future<StudentProgress> getStudentProgress(String xSchoolId, String studentId, { String academicYearId }) async
    test('test getStudentProgress', () async {
      // TODO
    });

    // List academic years
    //
    //Future<AcademicYearPage> listAcademicYears(String xSchoolId, { int page, int size }) async
    test('test listAcademicYears', () async {
      // TODO
    });

    // List announcements visible to the authenticated user
    //
    //Future<AnnouncementPage> listAnnouncements(String xSchoolId, { int page, int size }) async
    test('test listAnnouncements', () async {
      // TODO
    });

    // List assessments visible to the current user
    //
    //Future<BuiltList<Assessment>> listAssessments(String xSchoolId, { String sectionId, String status }) async
    test('test listAssessments', () async {
      // TODO
    });

    // Teacher views submissions for an assignment; students see only their own
    //
    //Future<BuiltList<AssignmentSubmission>> listAssignmentSubmissions(String xSchoolId, String assignmentId, { String status }) async
    test('test listAssignmentSubmissions', () async {
      // TODO
    });

    // List assignments visible to the current user
    //
    //Future<AssignmentPage> listAssignments(String xSchoolId, { String sectionId, String status, int page, int size }) async
    test('test listAssignments', () async {
      // TODO
    });

    // List attendance sessions by date and section
    //
    //Future<BuiltList<AttendanceSession>> listAttendanceSessions(String xSchoolId, { String sectionId, Date date, Date from, Date to }) async
    test('test listAttendanceSessions', () async {
      // TODO
    });

    // List school campuses
    //
    //Future<BuiltList<Campus>> listCampuses(String xSchoolId) async
    test('test listCampuses', () async {
      // TODO
    });

    // List configured grades
    //
    //Future<BuiltList<GradeLevel>> listGradeLevels(String xSchoolId) async
    test('test listGradeLevels', () async {
      // TODO
    });

    // List published learning resources visible to the user
    //
    //Future<LearningResourcePage> listLearningResources(String xSchoolId, { String subjectId, String sectionId, int page, int size }) async
    test('test listLearningResources', () async {
      // TODO
    });

    // List leave requests visible to the current user or authorized staff
    //
    //Future<BuiltList<LeaveRequest>> listLeaveRequests(String xSchoolId, { String status }) async
    test('test listLeaveRequests', () async {
      // TODO
    });

    // Get teaching assignments for the current teacher
    //
    //Future<BuiltList<TeachingAssignment>> listMyTeachingAssignments(String xSchoolId, { String academicYearId }) async
    test('test listMyTeachingAssignments', () async {
      // TODO
    });

    // Get current user's notification inbox
    //
    //Future<NotificationPage> listNotifications(String xSchoolId, { bool unreadOnly, int page, int size }) async
    test('test listNotifications', () async {
      // TODO
    });

    // Search approved and draft question-bank items
    //
    //Future<QuestionPage> listQuestionBankItems(String xSchoolId, { String subjectId, String questionType, String difficulty, int page, int size }) async
    test('test listQuestionBankItems', () async {
      // TODO
    });

    // List AI generation jobs requested by the current teacher
    //
    //Future<BuiltList<AiJob>> listQuestionGenerationJobs(String xSchoolId, { String status }) async
    test('test listQuestionGenerationJobs', () async {
      // TODO
    });

    // List active students in a section for teacher workflows
    //
    //Future<StudentPage> listSectionStudents(String xSchoolId, String sectionId, { int page, int size }) async
    test('test listSectionStudents', () async {
      // TODO
    });

    // List sections, optionally by grade or campus
    //
    //Future<BuiltList<Section>> listSections(String xSchoolId, { String gradeLevelId, String campusId }) async
    test('test listSections', () async {
      // TODO
    });

    // Search staff members
    //
    //Future<StaffPage> listStaff(String xSchoolId, { String q, int page, int size }) async
    test('test listStaff', () async {
      // TODO
    });

    // List guardians linked to a student; visible only to authorized staff and linked guardians
    //
    //Future<BuiltList<Guardian>> listStudentGuardians(String xSchoolId, String studentId) async
    test('test listStudentGuardians', () async {
      // TODO
    });

    // Search and list students
    //
    //Future<StudentPage> listStudents(String xSchoolId, { String q, String sectionId, String status, int page, int size }) async
    test('test listStudents', () async {
      // TODO
    });

    // List subjects
    //
    //Future<BuiltList<Subject>> listSubjects(String xSchoolId) async
    test('test listSubjects', () async {
      // TODO
    });

    // List school teaching assignments
    //
    //Future<BuiltList<TeachingAssignment>> listTeachingAssignments(String xSchoolId, { String academicYearId, String sectionId }) async
    test('test listTeachingAssignments', () async {
      // TODO
    });

    // Mark one notification as read
    //
    //Future markNotificationRead(String xSchoolId, String notificationId) async
    test('test markNotificationRead', () async {
      // TODO
    });

    // Publish and schedule an assessment
    //
    //Future<Assessment> publishAssessment(String xSchoolId, String assessmentId) async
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
    //Future replaceStudentGuardians(String xSchoolId, String studentId, StudentGuardianLinks studentGuardianLinks) async
    test('test replaceStudentGuardians', () async {
      // TODO
    });

    // Approve, edit or reject generated question candidates
    //
    //Future<AiQuestionReviewResult> reviewAiGeneratedQuestions(String xSchoolId, String jobId, AiQuestionReview aiQuestionReview) async
    test('test reviewAiGeneratedQuestions', () async {
      // TODO
    });

    // Teacher grades and provides feedback on a submission
    //
    //Future<AssignmentSubmission> reviewAssignmentSubmission(String xSchoolId, String assignmentId, String submissionId, SubmissionReview submissionReview) async
    test('test reviewAssignmentSubmission', () async {
      // TODO
    });

    // Revoke the current device token
    //
    //Future revokeDevice(DeviceRevocation deviceRevocation) async
    test('test revokeDevice', () async {
      // TODO
    });

    // Start an assessment attempt for the authenticated student
    //
    //Future<AssessmentAttempt> startAssessmentAttempt(String xSchoolId, String assessmentId, { String idempotencyKey }) async
    test('test startAssessmentAttempt', () async {
      // TODO
    });

    // Submit answers and finalize a student assessment attempt
    //
    //Future<AssessmentAttempt> submitAssessmentAttempt(String xSchoolId, String attemptId, AssessmentAttemptSubmit assessmentAttemptSubmit, { String idempotencyKey }) async
    test('test submitAssessmentAttempt', () async {
      // TODO
    });

    // Submit or resubmit assignment work as the authenticated student
    //
    //Future<AssignmentSubmission> submitAssignment(String xSchoolId, String assignmentId, AssignmentSubmissionCreate assignmentSubmissionCreate, { String idempotencyKey }) async
    test('test submitAssignment', () async {
      // TODO
    });

    // Edit a question-bank item owned by the school
    //
    //Future<Question> updateQuestionBankItem(String xSchoolId, String questionId, QuestionPatch questionPatch) async
    test('test updateQuestionBankItem', () async {
      // TODO
    });

    // Update school profile and configurable policy settings
    //
    //Future<SchoolProfile> updateSchoolProfile(String xSchoolId, SchoolProfilePatch schoolProfilePatch) async
    test('test updateSchoolProfile', () async {
      // TODO
    });

    // Update editable student profile fields
    //
    //Future<Student> updateStudent(String xSchoolId, String studentId, StudentPatch studentPatch) async
    test('test updateStudent', () async {
      // TODO
    });

    // Bulk save attendance records; safe to retry with the same idempotency key
    //
    //Future<AttendanceBulkResult> upsertAttendanceRecords(String xSchoolId, String sessionId, AttendanceBulkUpsert attendanceBulkUpsert, { String idempotencyKey }) async
    test('test upsertAttendanceRecords', () async {
      // TODO
    });

  });
}
