# Backend Project Structure — Quarkus Modular Monolith

```text
school-platform/
└── backend/
    ├── pom.xml
    ├── mvnw
    ├── mvnw.cmd
    ├── .mvn/wrapper/
    ├── src/main/java/com/acme/schoolplatform/
    │   ├── SchoolPlatformApplication.java
    │   ├── shared/
    │   │   ├── api/             # Problem details, pagination, request IDs, API filters
    │   │   ├── auth/            # CurrentPrincipal, claims mapping, permission evaluator
    │   │   ├── tenancy/         # TenantContext, SchoolContextResolver, tenant guards
    │   │   ├── persistence/     # base audited entity, query helpers (ids are Long, ADR-018)
    │   │   ├── files/           # Object storage port, signed URL service, file validation
    │   │   ├── messaging/       # Outbox, event envelope, retry policy
    │   │   ├── observability/   # Metrics, tracing, structured logging
    │   │   └── validation/      # Cross-module validation primitives
    │   ├── identity/
    │   │   ├── api/rest/        # /me, memberships, invitations
    │   │   ├── application/     # Membership and role use cases
    │   │   ├── domain/          # Membership, Role, Permission
    │   │   └── infrastructure/persistence/
    │   ├── schoolconfig/
    │   │   ├── api/rest/        # School, campus, academic year, grades, sections, subjects
    │   │   ├── application/
    │   │   ├── domain/
    │   │   └── infrastructure/persistence/
    │   ├── people/
    │   │   ├── api/rest/        # Students, guardians, staff, enrollments
    │   │   ├── application/
    │   │   ├── domain/
    │   │   └── infrastructure/persistence/
    │   ├── teaching/
    │   │   ├── api/rest/        # Teaching assignments, timetable
    │   │   ├── application/
    │   │   ├── domain/
    │   │   └── infrastructure/persistence/
    │   ├── attendance/
    │   │   ├── api/rest/        # Attendance sessions, bulk records, leave requests
    │   │   ├── application/     # Open, mark, finalize, correct, summarize
    │   │   ├── domain/          # AttendanceSession, AttendanceRecord, AttendancePolicy
    │   │   └── infrastructure/persistence/
    │   ├── content/
    │   │   ├── api/rest/        # Learning resources and file upload lifecycle
    │   │   ├── application/
    │   │   ├── domain/
    │   │   └── infrastructure/
    │   ├── assignments/
    │   │   ├── api/rest/
    │   │   ├── application/
    │   │   ├── domain/
    │   │   └── infrastructure/persistence/
    │   ├── assessment/
    │   │   ├── api/rest/        # Question bank, assessments, attempts, marks
    │   │   ├── application/
    │   │   ├── domain/
    │   │   └── infrastructure/persistence/
    │   ├── ai/
    │   │   ├── api/rest/        # AI job creation, polling, review decisions
    │   │   ├── application/     # Orchestration, prompt templates, output validation
    │   │   ├── domain/          # AiJob, CandidateQuestion, ReviewDecision
    │   │   └── infrastructure/  # LLM adapter, document extraction, queue workers
    │   ├── analytics/
    │   │   ├── api/rest/
    │   │   ├── application/     # Attendance and assessment read models
    │   │   └── infrastructure/  # Aggregate queries and scheduled projections
    │   ├── communication/
    │   │   ├── api/rest/        # Announcements and notification inbox
    │   │   ├── application/
    │   │   ├── domain/
    │   │   └── infrastructure/  # FCM/email/SMS adapters
    │   └── auditprivacy/
    │       ├── api/rest/        # Audit export and privacy requests (admin-only)
    │       ├── application/
    │       ├── domain/
    │       └── infrastructure/persistence/
    ├── src/main/resources/
    │   ├── application.properties
    │   ├── db/migration/        # Flyway V1__baseline.sql, V2__..., forward-only
    │   ├── prompts/             # Versioned AI prompt templates
    │   └── templates/           # Email/notification templates
    └── src/test/java/com/acme/schoolplatform/
        ├── unit/
        ├── integration/
        ├── security/             # Cross-school IDOR and role-boundary tests
        ├── contract/             # REST/OpenAPI contract tests
        └── architecture/         # Module dependency rules
```

## Module conventions

Each business module owns its domain model and persistence mapping. A typical module is organized as:

```text
attendance/
├── api/rest/
│   ├── AttendanceResource.java
│   ├── AttendanceRequestMapper.java
│   └── dto/
├── application/
│   ├── OpenAttendanceSession.java
│   ├── SaveAttendanceRecords.java
│   ├── FinalizeAttendanceSession.java
│   └── AttendanceSummaryQuery.java
├── domain/
│   ├── AttendanceSession.java
│   ├── AttendanceRecord.java
│   ├── AttendanceStatus.java
│   ├── AttendancePolicy.java
│   └── AttendanceRepository.java       # Port/interface
└── infrastructure/persistence/
    ├── AttendanceEntity.java
    ├── AttendanceRecordEntity.java
    └── PanacheAttendanceRepository.java
```

## Dependency rules

1. `api` depends on `application`, never on persistence entities.
2. `application` depends on the module's `domain` and shared ports, never on REST DTOs.
3. `domain` has no Quarkus, Hibernate or external-provider dependency.
4. `infrastructure` implements domain/application ports.
5. Cross-module calls go through an application facade or a domain event; do not import another module's persistence entity.
6. Transactions are opened at application use-case boundaries. Keep one business operation atomic.
7. All school-scoped repository methods require a resolved `SchoolContext`; do not expose generic `findById(id)` for school data.
8. Database migrations are forward-only and reviewed. Production Hibernate schema generation is disabled.

## Recommended Quarkus extensions

- `quarkus-rest-jackson` — REST endpoints and JSON binding.
- `quarkus-hibernate-orm-panache` — ORM with repository pattern preferred for this domain.
- `quarkus-jdbc-mysql` — MySQL JDBC datasource.
- `quarkus-flyway` plus the MySQL Flyway database module — schema migrations.
- `quarkus-oidc` — bearer-token validation against OIDC provider (e.g. Keycloak or managed IdP).
- `quarkus-hibernate-validator` — request/domain validation.
- `quarkus-smallrye-openapi` — generated API documentation.
- `quarkus-micrometer-registry-prometheus` — metrics.
- `quarkus-opentelemetry` — distributed tracing.
- `quarkus-scheduler` for simple recurring work; use Quartz or a durable queue/outbox for clustered/persistent jobs.
- A supported Redis client extension only when caching/rate limiting needs justify it.

## Configuration profiles

- `%dev`: local MySQL or Dev Services, debug logging, fake email/FCM adapters, local object store.
- `%test`: disposable database, deterministic clock, fake OIDC issuer, test object-store adapter.
- `%staging`: production-like OIDC, object storage, migrations, masked or synthetic data.
- `%prod`: secrets from secret manager, TLS, strict CORS, no schema auto-update, health/metrics endpoints protected.

Do not commit credentials, OIDC client secrets, database passwords, FCM service-account JSON or LLM API keys.
