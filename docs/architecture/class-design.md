# Class Design — School Platform

**Status (2026-12-16):** This is a target design. Almost none of it exists in code yet.

| Exists today | Not built yet |
|---|---|
| Backend: only `PlatformEndpointsTest` (no business classes). | Every backend class below, built slice by slice from M1. |
| Flutter: `AppConfig`, `schoolApiClientProvider`, `SchoolPlatformApp`, `WelcomeScreen`. | All other Flutter classes below. |
| The generated SDK: `DefaultApi`, `CurrentUser`, `Membership`, and others. | |

The class and package names follow `docs/architecture/backend-structure.md` and `flutter-structure.md`. Identity and permission classes follow ADR-011 and ADR-012, which are **PROPOSED** and pending Q-ID-1, Q-ID-2 and Q-ID-6. Treat those parts as provisional.

Marker used in the diagrams:
- `<<planned>>`: designed, not built.
- `<<proposed>>`: depends on an unapproved ADR.
- `<<exists>>`: in the repository today.

---

## 1. Backend layering (every module)

```mermaid
classDiagram
    direction LR
    class XxxResource {
        <<api/rest>>
        +endpoints from OpenAPI
    }
    class XxxRequestMapper {
        <<api/rest>>
        +toCommand(dto)
        +toResponse(domain)
    }
    class UseCase {
        <<application>>
        +execute(SchoolContext ctx, Command cmd)
    }
    class DomainAggregate {
        <<domain>>
        business rules + invariants
    }
    class XxxRepository {
        <<domain port / interface>>
        +findById(SchoolContext, id)
        +save(SchoolContext, aggregate)
    }
    class XxxEntity {
        <<infrastructure / JPA>>
    }
    class PanacheXxxRepository {
        <<infrastructure>>
    }

    XxxResource --> XxxRequestMapper
    XxxResource --> UseCase
    UseCase --> DomainAggregate
    UseCase --> XxxRepository
    PanacheXxxRepository ..|> XxxRepository
    PanacheXxxRepository --> XxxEntity
```

- **Repository ports** require a `SchoolContext`. No unscoped `findById` exists for school data.
- **REST DTOs** come from the OpenAPI contract and never leak into `application` or `domain`.
- **JPA entities** stay in `infrastructure`. The domain classes are plain Java (ADR-005).

---

## 2. Shared kernel: auth, tenancy, API errors

```mermaid
classDiagram
    direction TB
    class CurrentPrincipal {
        <<planned>>
        +String issuer
        +String subject
        +Optional~UUID~ userId
    }
    class SchoolContext {
        <<planned · immutable>>
        +UUID schoolId
        +UUID membershipId
        +UUID userId
        +Set~RoleCode~ roles
        +Set~Permission~ permissions
        +has(Permission) boolean
    }
    class SchoolContextResolver {
        <<planned · request filter>>
        +resolve(CurrentPrincipal, String xSchoolId) SchoolContext
    }
    class TenantGuard {
        <<planned>>
        +require(SchoolContext, Permission)
        +requireGuardianLink(SchoolContext, UUID studentId)
    }
    class PermissionEvaluator {
        <<planned>>
        +permissionsFor(Set~RoleCode~) Set~Permission~
    }
    class RolePermissionMap {
        <<proposed · code-defined, versioned>>
        +String version
        +grants  «RoleCode → Set of Permission»
    }
    class ProblemException {
        <<planned>>
        +int status
        +ProblemCode code
        +String detail
    }
    class ProblemCode {
        <<enumeration · seed>>
        UNAUTHENTICATED
        NOT_A_MEMBER
        MEMBERSHIP_SUSPENDED
        SCHOOL_SUSPENDED
        FORBIDDEN
        VALIDATION_FAILED
        CONFLICT
        INVITATION_INVALID
    }
    class Clock {
        <<port>>
        +now() Instant
    }

    SchoolContextResolver --> CurrentPrincipal
    SchoolContextResolver --> SchoolContext : builds
    SchoolContextResolver --> PermissionEvaluator
    PermissionEvaluator --> RolePermissionMap
    TenantGuard --> SchoolContext
    TenantGuard ..> ProblemException : throws
    ProblemException --> ProblemCode
```

---

## 3. Identity module

```mermaid
classDiagram
    direction TB
    class User {
        <<planned · global, not school-scoped>>
        +UUID id
        +OidcIdentity identity
        +String fullName
        +String email  «contact only, not unique»
        +String phoneE164
        +UserStatus status
        +recordLogin(Instant)
    }
    class OidcIdentity {
        <<value object>>
        +String issuer
        +String subject
    }
    class UserStatus {
        <<enumeration>>
        ACTIVE
        DISABLED
        LOCKED
    }
    class School {
        <<planned · schoolconfig>>
        +UUID id
        +String code
        +String name
        +SchoolStatus status
    }
    class Membership {
        <<planned>>
        +UUID id
        +UUID schoolId
        +UUID userId
        +MembershipStatus status
        +Set~RoleCode~ roles
        +isActive() boolean
        +assignRole(RoleCode, UUID byMembership)
        +suspend()
    }
    class MembershipStatus {
        <<enumeration>>
        ACTIVE
        SUSPENDED
        REMOVED
    }
    class RoleCode {
        <<enumeration · proposed fixed roles>>
        SCHOOL_ADMIN
        PRINCIPAL
        TEACHER
        STUDENT
        PARENT
    }
    class Permission {
        <<enumeration · code-defined>>
        STUDENT_READ
        STUDENT_WRITE
        ATTENDANCE_MARK
        ATTENDANCE_FINALIZE
        ATTENDANCE_CORRECT
        ASSESSMENT_PUBLISH
        AI_GENERATE
        ...
    }
    class Invitation {
        <<proposed · ADR-012>>
        +UUID id
        +UUID schoolId
        +InvitationTarget target
        +RoleCode role
        +String tokenHash  «SHA-256, never raw»
        +Instant expiresAt
        +Instant acceptedAt
        +Instant revokedAt
        +isUsable(Instant now) boolean
        +accept(User by, Instant now) Membership
        +revoke(Instant now)
    }
    class InvitationTarget {
        <<value object>>
        +TargetType type  «STAFF | GUARDIAN»
        +UUID recordId
    }

    class GetCurrentUser {
        <<application · GET /me>>
        +execute(CurrentPrincipal) CurrentUserView
    }
    class ResolveOrCreateUser {
        <<application>>
        +execute(CurrentPrincipal, claims) User
    }
    class AcceptInvitation {
        <<proposed · application, one tx>>
        +execute(CurrentPrincipal, String rawToken) Membership
    }
    class UserRepository {
        <<port>>
        +findByIdentity(OidcIdentity) Optional~User~
        +save(User)
    }
    class MembershipRepository {
        <<port>>
        +findActiveForUser(UUID userId) List~Membership~
        +findActive(UUID schoolId, UUID userId) Optional~Membership~
        +save(Membership)
    }
    class InvitationRepository {
        <<proposed port>>
        +findByTokenHashForUpdate(String) Optional~Invitation~
        +save(Invitation)
    }

    User *-- OidcIdentity
    User --> UserStatus
    Membership --> MembershipStatus
    Membership --> RoleCode
    Membership "0..*" --> "1" User
    Membership "0..*" --> "1" School
    Invitation *-- InvitationTarget
    Invitation --> RoleCode
    Invitation ..> Membership : creates on accept

    GetCurrentUser --> UserRepository
    GetCurrentUser --> MembershipRepository
    ResolveOrCreateUser --> UserRepository
    AcceptInvitation --> InvitationRepository
    AcceptInvitation --> MembershipRepository
    AcceptInvitation --> ResolveOrCreateUser
```

Rules carried by these classes:
- **`GetCurrentUser`** ignores `X-School-Id` and returns only active memberships of active schools. Its response maps to the generated `CurrentUser` and `Membership` shapes.
- **`User`** is found only by `OidcIdentity`. Email is never used for lookup or linking.
- **`Invitation.accept`** works only if the invitation is unaccepted, unrevoked and unexpired. It runs under `SELECT … FOR UPDATE`. Every failure returns `INVITATION_INVALID`.

---

## 4. Example business module: attendance

```mermaid
classDiagram
    direction TB
    class AttendanceResource {
        <<api/rest>>
        +POST /attendance/sessions
        +PUT /attendance/sessions/id/records
        +POST /attendance/sessions/id/finalize
        +GET /students/id/attendance-summary
    }
    class OpenAttendanceSession {
        <<application>>
        +execute(SchoolContext, OpenSessionCommand) AttendanceSession
    }
    class SaveAttendanceRecords {
        <<application>>
        +execute(SchoolContext, UUID sessionId, List~RecordInput~)
    }
    class FinalizeAttendanceSession {
        <<application>>
        +execute(SchoolContext, UUID sessionId)
    }
    class CorrectFinalizedAttendance {
        <<planned · M3-02, Q-ATT-1>>
        +execute(SchoolContext, UUID sessionId, changes, String reason)
    }
    class AttendanceSummaryQuery {
        <<application · read>>
        +forStudent(SchoolContext, UUID studentId) Summary
    }

    class AttendanceSession {
        <<domain aggregate>>
        +UUID id
        +UUID schoolId
        +UUID sectionId
        +UUID academicYearId
        +LocalDate date
        +String periodLabel
        +SessionStatus status
        +List~AttendanceRecord~ records
        +mark(UUID studentId, AttendanceStatus, String note)
        +finalize(UUID byStaff, Instant at)
        +reopen(String reason)
    }
    class AttendanceRecord {
        <<domain entity>>
        +UUID studentId
        +AttendanceStatus status
        +String note
    }
    class SessionStatus {
        <<enumeration>>
        DRAFT
        FINALIZED
        REOPENED
    }
    class AttendanceStatus {
        <<enumeration>>
        PRESENT
        ABSENT
        LATE
        EXCUSED
    }
    class AttendancePolicy {
        <<domain>>
        +BigDecimal minimumPercentage
        +BigDecimal warningPercentage
    }
    class AttendanceRepository {
        <<port>>
    }
    class RosterProvider {
        <<port · people facade>>
        +activeRoster(SchoolContext, UUID sectionId, LocalDate) Set~UUID~
    }
    class TeachingFacade {
        <<port · teaching facade>>
        +isAssigned(SchoolContext, UUID staffId, UUID sectionId) boolean
    }
    class AuditLog {
        <<port · auditprivacy>>
        +record(SchoolContext, action, entity, before, after)
    }
    class PanacheAttendanceRepository {
        <<infrastructure>>
    }

    AttendanceResource --> OpenAttendanceSession
    AttendanceResource --> SaveAttendanceRecords
    AttendanceResource --> FinalizeAttendanceSession
    AttendanceResource --> AttendanceSummaryQuery
    OpenAttendanceSession --> TeachingFacade
    SaveAttendanceRecords --> RosterProvider
    FinalizeAttendanceSession --> AuditLog
    CorrectFinalizedAttendance --> AuditLog
    OpenAttendanceSession --> AttendanceRepository
    SaveAttendanceRecords --> AttendanceRepository
    FinalizeAttendanceSession --> AttendanceRepository
    AttendanceSession "1" *-- "0..*" AttendanceRecord
    AttendanceSession --> SessionStatus
    AttendanceRecord --> AttendanceStatus
    AttendanceSummaryQuery --> AttendancePolicy
    PanacheAttendanceRepository ..|> AttendanceRepository
```

- **Cross-module access** goes through facades (`RosterProvider`, `TeachingFacade`). Attendance never imports `people` or `teaching` entities.
- **`finalize()`** rejects further `mark()` calls. A change after finalization needs `reopen(reason)`, the `ATTENDANCE_CORRECT` permission and an audit event.

---

## 5. Other modules: main domain classes

| Module | Aggregates / entities | Main use cases | Notes |
|---|---|---|---|
| schoolconfig | `School`, `Campus`, `AcademicYear`, `GradeLevel`, `Section`, `Subject` | CreateCampus, OpenAcademicYear, CreateSection | Whether sections are tied to an academic year is open (Q-ACAD-1). |
| people | `Student`, `Guardian`, `StudentGuardianLink`, `Staff`, `Enrollment` | AdmitStudent, LinkGuardian, EnrollStudent, Transfer | One active enrollment per student per year. Exposes the `RosterProvider` and `GuardianLinkChecker` facades. |
| teaching | `TeachingAssignment`, `TimetableEntry` | AssignTeacher, PublishTimetable | Exposes `TeachingFacade`. |
| content | `FileAsset`, `LearningResource`, `ResourceTarget` | CreateUploadIntent, CompleteUpload, PublishResource | Uses the `ObjectStoragePort` and `SignedUrlService` (shared/files). |
| assignments | `Assignment`, `Submission` | CreateAssignment, Submit, ReviewSubmission | |
| assessment | `Question`, `QuestionOption`, `Assessment`, `AssessmentQuestion`, `Attempt`, `AttemptAnswer` | PublishAssessment, StartAttempt, SubmitAttempt, Score | |
| ai | `AiJob`, `CandidateQuestion`, `ReviewDecision` | RequestGeneration, ProcessJob (worker), ReviewJob | Uses `LlmPort` (provider-neutral). Output is always a draft. |
| communication | `Announcement`, `Notification`, `NotificationDelivery`, `UserDevice` | PublishAnnouncement, Notify, MarkRead, RegisterDevice | Uses `PushPort` (FCM adapter). |
| auditprivacy | `AuditEvent`, `ConsentRecord`, `PrivacyRequest` | RecordAudit, CaptureConsent, ExportAudit | |
| shared/messaging | `OutboxEvent`, `IdempotencyRecord` | OutboxPublisher, IdempotencyFilter | |

---

## 6. Flutter client

```mermaid
classDiagram
    direction TB
    class AppConfig {
        <<exists>>
        +String apiBaseUrl
    }
    class schoolApiClientProvider {
        <<exists · Riverpod Provider>>
        builds SchoolApiClient with AppConfig.apiBaseUrl
    }
    class SchoolApiClient {
        <<generated · never hand-edited>>
        +getDefaultApi() DefaultApi
    }
    class DefaultApi {
        <<generated>>
        +getCurrentUser() CurrentUser
        +listStudents(xSchoolId, ...)
        ...
    }
    class CurrentUser {
        <<generated model>>
        userId, fullName, email, phone, memberships
    }
    class Membership {
        <<generated model · M0.1>>
        schoolId, schoolName, roles, status
    }

    class AuthSessionManager {
        <<planned · core/auth>>
        +signIn() «OIDC Auth Code + PKCE»
        +signOut()
        +accessToken() Future~String~
        +Stream~SessionState~ state
    }
    class SecureTokenStore {
        <<planned · platform secure storage>>
    }
    class AuthInterceptor {
        <<planned · Dio>>
        adds Authorization header
    }
    class SchoolContextInterceptor {
        <<planned · Dio>>
        adds X-School-Id (not on /me)
    }
    class ProblemErrorMapper {
        <<planned · core/network>>
        Problem JSON → AppFailure
    }
    class ActiveSchoolController {
        <<planned · core/tenancy · Notifier>>
        +select(Membership)
        +Membership? active
    }
    class CurrentUserRepository {
        <<planned · features/sign_in data>>
        +fetch() Future~CurrentUser~
    }
    class AppRouter {
        <<planned · go_router>>
        role route groups: /teacher /student /parent /admin /principal
    }
    class RouteGuards {
        <<planned · UX only>>
    }
    class AttendanceRepository_F {
        <<planned · features/attendance>>
        remote (SDK) + local Drift draft queue
    }
    class AttendanceViewModel {
        <<planned · Riverpod Notifier>>
        immutable AttendanceViewState
    }

    schoolApiClientProvider --> AppConfig
    schoolApiClientProvider --> SchoolApiClient
    SchoolApiClient --> DefaultApi
    DefaultApi ..> CurrentUser
    CurrentUser *-- Membership
    SchoolApiClient --> AuthInterceptor
    SchoolApiClient --> SchoolContextInterceptor
    SchoolApiClient --> ProblemErrorMapper
    AuthInterceptor --> AuthSessionManager
    AuthSessionManager --> SecureTokenStore
    SchoolContextInterceptor --> ActiveSchoolController
    CurrentUserRepository --> DefaultApi
    ActiveSchoolController --> CurrentUserRepository
    AppRouter --> RouteGuards
    RouteGuards --> AuthSessionManager
    RouteGuards --> ActiveSchoolController
    AttendanceViewModel --> AttendanceRepository_F
    AttendanceRepository_F --> DefaultApi
```

- **Generated SDK only.** Repositories use the generated `DefaultApi` and models. They never hard-code paths or duplicate DTOs.
- **Route guards are UX only.** The backend re-authorizes every request.
- **Offline attendance drafts** carry a client operation UUID and idempotency key. They show as "Pending sync" until the server confirms.
