// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'serializers.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializers _$serializers = (Serializers().toBuilder()
      ..add($AnnouncementCreate.serializer)
      ..add($AssessmentCreate.serializer)
      ..add($AssignmentCreate.serializer)
      ..add($AttendanceSessionCreate.serializer)
      ..add($EnrollmentCreate.serializer)
      ..add($GuardianCreate.serializer)
      ..add($LearningResourceCreate.serializer)
      ..add($LeaveRequestCreate.serializer)
      ..add($QuestionCreate.serializer)
      ..add($StaffCreate.serializer)
      ..add($StudentCreate.serializer)
      ..add(AcademicYear.serializer)
      ..add(AcademicYearCreate.serializer)
      ..add(AcademicYearPage.serializer)
      ..add(AcademicYearPatch.serializer)
      ..add(AcademicYearStatus.serializer)
      ..add(AiJob.serializer)
      ..add(AiJobCandidateQuestionsInner.serializer)
      ..add(AiJobStatusEnum.serializer)
      ..add(AiQuestionReview.serializer)
      ..add(AiQuestionReviewDecisionsInner.serializer)
      ..add(AiQuestionReviewDecisionsInnerDecisionEnum.serializer)
      ..add(AiQuestionReviewDecisionsInnerEditedQuestion.serializer)
      ..add(AiQuestionReviewResult.serializer)
      ..add(Announcement.serializer)
      ..add(AnnouncementCreateAudienceTypeEnum.serializer)
      ..add(AnnouncementPage.serializer)
      ..add(Assessment.serializer)
      ..add(AssessmentAttempt.serializer)
      ..add(AssessmentAttemptStatusEnum.serializer)
      ..add(AssessmentAttemptSubmit.serializer)
      ..add(AssessmentAttemptSubmitAnswersInner.serializer)
      ..add(AssessmentCreateAssessmentTypeEnum.serializer)
      ..add(Assignment.serializer)
      ..add(AssignmentAllOfSubmissionSummary.serializer)
      ..add(AssignmentPage.serializer)
      ..add(AssignmentSubmission.serializer)
      ..add(AssignmentSubmissionCreate.serializer)
      ..add(AttendanceBulkResult.serializer)
      ..add(AttendanceBulkUpsert.serializer)
      ..add(AttendanceBulkUpsertRecordsInner.serializer)
      ..add(AttendanceBulkUpsertRecordsInnerStatusEnum.serializer)
      ..add(AttendanceSession.serializer)
      ..add(AttendanceSessionStatusEnum.serializer)
      ..add(AttendanceSummary.serializer)
      ..add(AttendanceSummaryRiskStatusEnum.serializer)
      ..add(Campus.serializer)
      ..add(CampusCreate.serializer)
      ..add(CampusPage.serializer)
      ..add(CampusPatch.serializer)
      ..add(CampusStatus.serializer)
      ..add(CurrentUser.serializer)
      ..add(DashboardSummary.serializer)
      ..add(DashboardSummaryWidgetsInner.serializer)
      ..add(DashboardSummaryWidgetsInnerValue.serializer)
      ..add(DeviceRegistration.serializer)
      ..add(DeviceRegistrationPlatformEnum.serializer)
      ..add(DeviceRevocation.serializer)
      ..add(Enrollment.serializer)
      ..add(FileAsset.serializer)
      ..add(FileAssetScanStatusEnum.serializer)
      ..add(FileUploadIntent.serializer)
      ..add(FileUploadIntentHttpMethodEnum.serializer)
      ..add(FileUploadIntentRequest.serializer)
      ..add(FileUploadIntentRequestPurposeEnum.serializer)
      ..add(GradeLevel.serializer)
      ..add(GradeLevelCreate.serializer)
      ..add(GradeLevelPatch.serializer)
      ..add(GradeLevelStatus.serializer)
      ..add(Guardian.serializer)
      ..add(LearningResource.serializer)
      ..add(LearningResourceCreateResourceTypeEnum.serializer)
      ..add(LearningResourcePage.serializer)
      ..add(LeaveDecision.serializer)
      ..add(LeaveDecisionDecisionEnum.serializer)
      ..add(LeaveRequest.serializer)
      ..add(Membership.serializer)
      ..add(NotificationPage.serializer)
      ..add(NotificationPageItemsInner.serializer)
      ..add(PageMeta.serializer)
      ..add(PlatformCampusPatch.serializer)
      ..add(PlatformSchool.serializer)
      ..add(PlatformSchoolCreate.serializer)
      ..add(PlatformSchoolPage.serializer)
      ..add(PlatformSchoolPatch.serializer)
      ..add(PostalAddress.serializer)
      ..add(PostalAddressPatch.serializer)
      ..add(Problem.serializer)
      ..add(ProblemFieldErrorsInner.serializer)
      ..add(Question.serializer)
      ..add(QuestionCreateDifficultyEnum.serializer)
      ..add(QuestionCreateOptionsInner.serializer)
      ..add(QuestionCreateQuestionTypeEnum.serializer)
      ..add(QuestionGenerationRequest.serializer)
      ..add(QuestionGenerationRequestDifficultyMix.serializer)
      ..add(QuestionGenerationRequestQuestionCounts.serializer)
      ..add(QuestionPage.serializer)
      ..add(QuestionPatch.serializer)
      ..add(QuestionPatchStatusEnum.serializer)
      ..add(SchoolBoard.serializer)
      ..add(SchoolCodeFinalization.serializer)
      ..add(SchoolManagementType.serializer)
      ..add(SchoolProfile.serializer)
      ..add(SchoolProfilePatch.serializer)
      ..add(SchoolStatus.serializer)
      ..add(Section.serializer)
      ..add(SectionCreate.serializer)
      ..add(SectionPatch.serializer)
      ..add(SectionPerformance.serializer)
      ..add(SectionPerformanceTopicBreakdownInner.serializer)
      ..add(SectionStatus.serializer)
      ..add(Staff.serializer)
      ..add(StaffPage.serializer)
      ..add(Student.serializer)
      ..add(StudentGuardianLinks.serializer)
      ..add(StudentGuardianLinksGuardiansInner.serializer)
      ..add(StudentPage.serializer)
      ..add(StudentPatch.serializer)
      ..add(StudentPatchStatusEnum.serializer)
      ..add(StudentProgress.serializer)
      ..add(StudentProgressSubjectsInner.serializer)
      ..add(StudentProgressSubjectsInnerTopicsInner.serializer)
      ..add(
          StudentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum.serializer)
      ..add(Subject.serializer)
      ..add(SubjectCreate.serializer)
      ..add(SubjectPatch.serializer)
      ..add(SubjectStatus.serializer)
      ..add(SubmissionReview.serializer)
      ..add(TeachingAssignment.serializer)
      ..add(TeachingAssignmentCreate.serializer)
      ..add(VersionedCommand.serializer)
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(AcademicYear)]),
          () => ListBuilder<AcademicYear>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(AiJobCandidateQuestionsInner)]),
          () => ListBuilder<AiJobCandidateQuestionsInner>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(AiQuestionReviewDecisionsInner)]),
          () => ListBuilder<AiQuestionReviewDecisionsInner>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Announcement)]),
          () => ListBuilder<Announcement>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(AssessmentAttemptSubmitAnswersInner)]),
          () => ListBuilder<AssessmentAttemptSubmitAnswersInner>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Assignment)]),
          () => ListBuilder<Assignment>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(AttendanceBulkUpsertRecordsInner)]),
          () => ListBuilder<AttendanceBulkUpsertRecordsInner>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Campus)]),
          () => ListBuilder<Campus>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(DashboardSummaryWidgetsInner)]),
          () => ListBuilder<DashboardSummaryWidgetsInner>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(String)]),
          () => ListBuilder<String>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(LearningResource)]),
          () => ListBuilder<LearningResource>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Membership)]),
          () => ListBuilder<Membership>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(NotificationPageItemsInner)]),
          () => ListBuilder<NotificationPageItemsInner>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(PlatformSchool)]),
          () => ListBuilder<PlatformSchool>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(ProblemFieldErrorsInner)]),
          () => ListBuilder<ProblemFieldErrorsInner>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Question)]),
          () => ListBuilder<Question>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(QuestionCreateOptionsInner)]),
          () => ListBuilder<QuestionCreateOptionsInner>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(QuestionCreateOptionsInner)]),
          () => ListBuilder<QuestionCreateOptionsInner>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(SectionPerformanceTopicBreakdownInner)]),
          () => ListBuilder<SectionPerformanceTopicBreakdownInner>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Staff)]),
          () => ListBuilder<Staff>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(String)]),
          () => ListBuilder<String>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(String)]),
          () => ListBuilder<String>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(String)]),
          () => ListBuilder<String>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(String)]),
          () => ListBuilder<String>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(String)]),
          () => ListBuilder<String>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(String)]),
          () => ListBuilder<String>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Student)]),
          () => ListBuilder<Student>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(StudentGuardianLinksGuardiansInner)]),
          () => ListBuilder<StudentGuardianLinksGuardiansInner>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(StudentProgressSubjectsInner)]),
          () => ListBuilder<StudentProgressSubjectsInner>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(StudentProgressSubjectsInnerTopicsInner)]),
          () => ListBuilder<StudentProgressSubjectsInnerTopicsInner>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(int)]),
          () => ListBuilder<int>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(int)]),
          () => ListBuilder<int>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(int)]),
          () => ListBuilder<int>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(int)]),
          () => ListBuilder<int>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(int)]),
          () => ListBuilder<int>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(int)]),
          () => ListBuilder<int>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(int)]),
          () => ListBuilder<int>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(int)]),
          () => ListBuilder<int>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(int)]),
          () => ListBuilder<int>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(int)]),
          () => ListBuilder<int>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(int)]),
          () => ListBuilder<int>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(int)]),
          () => ListBuilder<int>())
      ..addBuilderFactory(
          const FullType(
              BuiltMap, const [const FullType(String), const FullType(String)]),
          () => MapBuilder<String, String>())
      ..addBuilderFactory(
          const FullType(
              BuiltMap, const [const FullType(String), const FullType(int)]),
          () => MapBuilder<String, int>()))
    .build();

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
