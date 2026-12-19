//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_import

import 'package:one_of_serializer/any_of_serializer.dart';
import 'package:one_of_serializer/one_of_serializer.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:built_value/standard_json_plugin.dart';
import 'package:built_value/iso_8601_date_time_serializer.dart';
import 'package:school_api_client/src/date_serializer.dart';
import 'package:school_api_client/src/model/date.dart';

import 'package:school_api_client/src/model/academic_year.dart';
import 'package:school_api_client/src/model/academic_year_create.dart';
import 'package:school_api_client/src/model/academic_year_page.dart';
import 'package:school_api_client/src/model/academic_year_patch.dart';
import 'package:school_api_client/src/model/academic_year_status.dart';
import 'package:school_api_client/src/model/ai_job.dart';
import 'package:school_api_client/src/model/ai_job_candidate_questions_inner.dart';
import 'package:school_api_client/src/model/ai_question_review.dart';
import 'package:school_api_client/src/model/ai_question_review_decisions_inner.dart';
import 'package:school_api_client/src/model/ai_question_review_decisions_inner_edited_question.dart';
import 'package:school_api_client/src/model/ai_question_review_result.dart';
import 'package:school_api_client/src/model/announcement.dart';
import 'package:school_api_client/src/model/announcement_create.dart';
import 'package:school_api_client/src/model/announcement_page.dart';
import 'package:school_api_client/src/model/assessment.dart';
import 'package:school_api_client/src/model/assessment_attempt.dart';
import 'package:school_api_client/src/model/assessment_attempt_submit.dart';
import 'package:school_api_client/src/model/assessment_attempt_submit_answers_inner.dart';
import 'package:school_api_client/src/model/assessment_create.dart';
import 'package:school_api_client/src/model/assignment.dart';
import 'package:school_api_client/src/model/assignment_all_of_submission_summary.dart';
import 'package:school_api_client/src/model/assignment_create.dart';
import 'package:school_api_client/src/model/assignment_page.dart';
import 'package:school_api_client/src/model/assignment_submission.dart';
import 'package:school_api_client/src/model/assignment_submission_create.dart';
import 'package:school_api_client/src/model/attendance_bulk_result.dart';
import 'package:school_api_client/src/model/attendance_bulk_upsert.dart';
import 'package:school_api_client/src/model/attendance_bulk_upsert_records_inner.dart';
import 'package:school_api_client/src/model/attendance_session.dart';
import 'package:school_api_client/src/model/attendance_session_create.dart';
import 'package:school_api_client/src/model/attendance_summary.dart';
import 'package:school_api_client/src/model/campus.dart';
import 'package:school_api_client/src/model/campus_create.dart';
import 'package:school_api_client/src/model/campus_page.dart';
import 'package:school_api_client/src/model/campus_patch.dart';
import 'package:school_api_client/src/model/campus_status.dart';
import 'package:school_api_client/src/model/current_user.dart';
import 'package:school_api_client/src/model/dashboard_summary.dart';
import 'package:school_api_client/src/model/dashboard_summary_widgets_inner.dart';
import 'package:school_api_client/src/model/dashboard_summary_widgets_inner_value.dart';
import 'package:school_api_client/src/model/device_registration.dart';
import 'package:school_api_client/src/model/device_revocation.dart';
import 'package:school_api_client/src/model/enrollment.dart';
import 'package:school_api_client/src/model/enrollment_create.dart';
import 'package:school_api_client/src/model/file_asset.dart';
import 'package:school_api_client/src/model/file_upload_intent.dart';
import 'package:school_api_client/src/model/file_upload_intent_request.dart';
import 'package:school_api_client/src/model/grade_level.dart';
import 'package:school_api_client/src/model/grade_level_create.dart';
import 'package:school_api_client/src/model/grade_level_patch.dart';
import 'package:school_api_client/src/model/grade_level_status.dart';
import 'package:school_api_client/src/model/guardian.dart';
import 'package:school_api_client/src/model/guardian_create.dart';
import 'package:school_api_client/src/model/learning_resource.dart';
import 'package:school_api_client/src/model/learning_resource_create.dart';
import 'package:school_api_client/src/model/learning_resource_page.dart';
import 'package:school_api_client/src/model/leave_decision.dart';
import 'package:school_api_client/src/model/leave_request.dart';
import 'package:school_api_client/src/model/leave_request_create.dart';
import 'package:school_api_client/src/model/membership.dart';
import 'package:school_api_client/src/model/notification_page.dart';
import 'package:school_api_client/src/model/notification_page_items_inner.dart';
import 'package:school_api_client/src/model/page_meta.dart';
import 'package:school_api_client/src/model/platform_campus_patch.dart';
import 'package:school_api_client/src/model/platform_school.dart';
import 'package:school_api_client/src/model/platform_school_create.dart';
import 'package:school_api_client/src/model/platform_school_page.dart';
import 'package:school_api_client/src/model/platform_school_patch.dart';
import 'package:school_api_client/src/model/postal_address.dart';
import 'package:school_api_client/src/model/postal_address_patch.dart';
import 'package:school_api_client/src/model/problem.dart';
import 'package:school_api_client/src/model/problem_field_errors_inner.dart';
import 'package:school_api_client/src/model/question.dart';
import 'package:school_api_client/src/model/question_create.dart';
import 'package:school_api_client/src/model/question_create_options_inner.dart';
import 'package:school_api_client/src/model/question_generation_request.dart';
import 'package:school_api_client/src/model/question_generation_request_difficulty_mix.dart';
import 'package:school_api_client/src/model/question_generation_request_question_counts.dart';
import 'package:school_api_client/src/model/question_page.dart';
import 'package:school_api_client/src/model/question_patch.dart';
import 'package:school_api_client/src/model/school_board.dart';
import 'package:school_api_client/src/model/school_code_finalization.dart';
import 'package:school_api_client/src/model/school_management_type.dart';
import 'package:school_api_client/src/model/school_profile.dart';
import 'package:school_api_client/src/model/school_profile_patch.dart';
import 'package:school_api_client/src/model/school_status.dart';
import 'package:school_api_client/src/model/section.dart';
import 'package:school_api_client/src/model/section_create.dart';
import 'package:school_api_client/src/model/section_patch.dart';
import 'package:school_api_client/src/model/section_performance.dart';
import 'package:school_api_client/src/model/section_performance_topic_breakdown_inner.dart';
import 'package:school_api_client/src/model/section_status.dart';
import 'package:school_api_client/src/model/staff.dart';
import 'package:school_api_client/src/model/staff_create.dart';
import 'package:school_api_client/src/model/staff_page.dart';
import 'package:school_api_client/src/model/student.dart';
import 'package:school_api_client/src/model/student_create.dart';
import 'package:school_api_client/src/model/student_guardian_links.dart';
import 'package:school_api_client/src/model/student_guardian_links_guardians_inner.dart';
import 'package:school_api_client/src/model/student_page.dart';
import 'package:school_api_client/src/model/student_patch.dart';
import 'package:school_api_client/src/model/student_progress.dart';
import 'package:school_api_client/src/model/student_progress_subjects_inner.dart';
import 'package:school_api_client/src/model/student_progress_subjects_inner_topics_inner.dart';
import 'package:school_api_client/src/model/subject.dart';
import 'package:school_api_client/src/model/subject_create.dart';
import 'package:school_api_client/src/model/subject_patch.dart';
import 'package:school_api_client/src/model/subject_status.dart';
import 'package:school_api_client/src/model/submission_review.dart';
import 'package:school_api_client/src/model/teaching_assignment.dart';
import 'package:school_api_client/src/model/teaching_assignment_create.dart';
import 'package:school_api_client/src/model/versioned_command.dart';

part 'serializers.g.dart';

@SerializersFor([
  AcademicYear,
  AcademicYearCreate,
  AcademicYearPage,
  AcademicYearPatch,
  AcademicYearStatus,
  AiJob,
  AiJobCandidateQuestionsInner,
  AiQuestionReview,
  AiQuestionReviewDecisionsInner,
  AiQuestionReviewDecisionsInnerEditedQuestion,
  AiQuestionReviewResult,
  Announcement,
  AnnouncementCreate,$AnnouncementCreate,
  AnnouncementPage,
  Assessment,
  AssessmentAttempt,
  AssessmentAttemptSubmit,
  AssessmentAttemptSubmitAnswersInner,
  AssessmentCreate,$AssessmentCreate,
  Assignment,
  AssignmentAllOfSubmissionSummary,
  AssignmentCreate,$AssignmentCreate,
  AssignmentPage,
  AssignmentSubmission,
  AssignmentSubmissionCreate,
  AttendanceBulkResult,
  AttendanceBulkUpsert,
  AttendanceBulkUpsertRecordsInner,
  AttendanceSession,
  AttendanceSessionCreate,$AttendanceSessionCreate,
  AttendanceSummary,
  Campus,
  CampusCreate,
  CampusPage,
  CampusPatch,
  CampusStatus,
  CurrentUser,
  DashboardSummary,
  DashboardSummaryWidgetsInner,
  DashboardSummaryWidgetsInnerValue,
  DeviceRegistration,
  DeviceRevocation,
  Enrollment,
  EnrollmentCreate,$EnrollmentCreate,
  FileAsset,
  FileUploadIntent,
  FileUploadIntentRequest,
  GradeLevel,
  GradeLevelCreate,
  GradeLevelPatch,
  GradeLevelStatus,
  Guardian,
  GuardianCreate,$GuardianCreate,
  LearningResource,
  LearningResourceCreate,$LearningResourceCreate,
  LearningResourcePage,
  LeaveDecision,
  LeaveRequest,
  LeaveRequestCreate,$LeaveRequestCreate,
  Membership,
  NotificationPage,
  NotificationPageItemsInner,
  PageMeta,
  PlatformCampusPatch,
  PlatformSchool,
  PlatformSchoolCreate,
  PlatformSchoolPage,
  PlatformSchoolPatch,
  PostalAddress,
  PostalAddressPatch,
  Problem,
  ProblemFieldErrorsInner,
  Question,
  QuestionCreate,$QuestionCreate,
  QuestionCreateOptionsInner,
  QuestionGenerationRequest,
  QuestionGenerationRequestDifficultyMix,
  QuestionGenerationRequestQuestionCounts,
  QuestionPage,
  QuestionPatch,
  SchoolBoard,
  SchoolCodeFinalization,
  SchoolManagementType,
  SchoolProfile,
  SchoolProfilePatch,
  SchoolStatus,
  Section,
  SectionCreate,
  SectionPatch,
  SectionPerformance,
  SectionPerformanceTopicBreakdownInner,
  SectionStatus,
  Staff,
  StaffCreate,$StaffCreate,
  StaffPage,
  Student,
  StudentCreate,$StudentCreate,
  StudentGuardianLinks,
  StudentGuardianLinksGuardiansInner,
  StudentPage,
  StudentPatch,
  StudentProgress,
  StudentProgressSubjectsInner,
  StudentProgressSubjectsInnerTopicsInner,
  Subject,
  SubjectCreate,
  SubjectPatch,
  SubjectStatus,
  SubmissionReview,
  TeachingAssignment,
  TeachingAssignmentCreate,
  VersionedCommand,
])
Serializers serializers = (_$serializers.toBuilder()
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(Student)]),
        () => ListBuilder<Student>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(SectionPerformanceTopicBreakdownInner)]),
        () => ListBuilder<SectionPerformanceTopicBreakdownInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(AttendanceBulkUpsertRecordsInner)]),
        () => ListBuilder<AttendanceBulkUpsertRecordsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltMap, [FullType(String), FullType(String)]),
        () => MapBuilder<String, String>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(Campus)]),
        () => ListBuilder<Campus>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(PlatformSchool)]),
        () => ListBuilder<PlatformSchool>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(Question)]),
        () => ListBuilder<Question>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(AttendanceSession)]),
        () => ListBuilder<AttendanceSession>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(AiQuestionReviewDecisionsInner)]),
        () => ListBuilder<AiQuestionReviewDecisionsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(StudentGuardianLinksGuardiansInner)]),
        () => ListBuilder<StudentGuardianLinksGuardiansInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(QuestionCreateOptionsInner)]),
        () => ListBuilder<QuestionCreateOptionsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(AssessmentAttemptSubmitAnswersInner)]),
        () => ListBuilder<AssessmentAttemptSubmitAnswersInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(StudentProgressSubjectsInnerTopicsInner)]),
        () => ListBuilder<StudentProgressSubjectsInnerTopicsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(AiJobCandidateQuestionsInner)]),
        () => ListBuilder<AiJobCandidateQuestionsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ProblemFieldErrorsInner)]),
        () => ListBuilder<ProblemFieldErrorsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltMap, [FullType(String), FullType(int)]),
        () => MapBuilder<String, int>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(Assessment)]),
        () => ListBuilder<Assessment>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(AssignmentSubmission)]),
        () => ListBuilder<AssignmentSubmission>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(AcademicYear)]),
        () => ListBuilder<AcademicYear>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(Staff)]),
        () => ListBuilder<Staff>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(TeachingAssignment)]),
        () => ListBuilder<TeachingAssignment>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(Announcement)]),
        () => ListBuilder<Announcement>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(LeaveRequest)]),
        () => ListBuilder<LeaveRequest>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(Membership)]),
        () => ListBuilder<Membership>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(StudentProgressSubjectsInner)]),
        () => ListBuilder<StudentProgressSubjectsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(GradeLevel)]),
        () => ListBuilder<GradeLevel>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(AiJob)]),
        () => ListBuilder<AiJob>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(Guardian)]),
        () => ListBuilder<Guardian>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(NotificationPageItemsInner)]),
        () => ListBuilder<NotificationPageItemsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(DashboardSummaryWidgetsInner)]),
        () => ListBuilder<DashboardSummaryWidgetsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(int)]),
        () => ListBuilder<int>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(LearningResource)]),
        () => ListBuilder<LearningResource>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(Section)]),
        () => ListBuilder<Section>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(Subject)]),
        () => ListBuilder<Subject>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(Assignment)]),
        () => ListBuilder<Assignment>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(String)]),
        () => ListBuilder<String>(),
      )
      ..add(AnnouncementCreate.serializer)
      ..add(AssessmentCreate.serializer)
      ..add(AssignmentCreate.serializer)
      ..add(AttendanceSessionCreate.serializer)
      ..add(EnrollmentCreate.serializer)
      ..add(GuardianCreate.serializer)
      ..add(LearningResourceCreate.serializer)
      ..add(LeaveRequestCreate.serializer)
      ..add(QuestionCreate.serializer)
      ..add(StaffCreate.serializer)
      ..add(StudentCreate.serializer)
      ..add(const OneOfSerializer())
      ..add(const AnyOfSerializer())
      ..add(const DateSerializer())
      ..add(Iso8601DateTimeSerializer())
    ).build();

Serializers standardSerializers =
    (serializers.toBuilder()..addPlugin(StandardJsonPlugin())).build();
