# System Design — School Platform

**Status (2026-12-16):** Target design for MVP, with the M0 foundation in place.
- **Built:** the Quarkus app shell (health, static OpenAPI), the Flutter shell with the generated SDK, MySQL 8.4 and Redis in Docker Compose, the contract sync scripts and CI.
- **Not built yet:** every business module and integration below (OIDC, object storage, FCM, LLM).

Sources: `docs/product/PRD.md`, `docs/architecture/decisions.md` (ADR-001 to ADR-013), `backend-structure.md`, `flutter-structure.md`, `contracts/openapi/school-platform.yaml`.

Diagrams use Mermaid and render on GitHub, GitLab and in most IDEs.

---

## 1. System context

```mermaid
flowchart LR
    subgraph Users["People"]
        T[Teacher]
        S[Student]
        P[Parent / Guardian]
        A[School Admin / Principal]
    end

    subgraph Client["Flutter app (Android · iOS · Web)"]
        APP[Role-aware Flutter client<br/>Riverpod · go_router · Dio<br/>generated school_api_client]
    end

    subgraph Platform["School Platform (one deployment)"]
        API[Quarkus modular monolith<br/>REST /api/v1]
    end

    IDP[(OIDC provider<br/>Keycloak or managed)]
    DB[(MySQL 8.4<br/>shared schema, school_id)]
    REDIS[(Redis<br/>cache / rate limit only)]
    OBJ[(Private S3-compatible<br/>object storage)]
    FCM[Firebase Cloud Messaging]
    LLM[LLM provider<br/>via neutral adapter]

    T & S & P & A --> APP
    APP -- "Auth Code + PKCE" --> IDP
    APP -- "Bearer JWT + X-School-Id" --> API
    APP -- "short-lived signed URL<br/>(upload / download)" --> OBJ
    API -- "validate JWT (JWKS)" --> IDP
    API --> DB
    API --> REDIS
    API -- "presign, verify, scan" --> OBJ
    API -- "push (delivery channel only)" --> FCM
    API -- "async jobs, structured output" --> LLM
    FCM -. push .-> APP
```

**Key rules**
- **One backend and one client** (ADR-001, ADR-002). No microservices, Kafka, GraphQL or second frontend without an ADR.
- **The OIDC provider owns credentials** (ADR-004). The app never stores passwords or rotates refresh tokens.
- **File bytes never pass through MySQL** (ADR-008). Buckets are private and URLs are short-lived and signed.
- **Redis is never authoritative.** It never holds attendance or marks.
- **FCM is a delivery channel.** The in-app `notifications` table is the system of record.

---

## 2. Backend containers and modules

```mermaid
flowchart TB
    subgraph Quarkus["Quarkus application (single deployable)"]
        direction TB
        subgraph Edge["HTTP edge"]
            F1[OIDC bearer filter<br/>quarkus-oidc]
            F2[SchoolContextResolver<br/>X-School-Id → active membership]
            F3[Problem+JSON mapper<br/>request-id, pagination]
        end

        subgraph Modules["Business modules (api → application → domain ← infrastructure)"]
            ID[identity<br/>/me, memberships, invitations]
            SC[schoolconfig<br/>school, campus, year, grade, section, subject]
            PE[people<br/>students, guardians, staff, enrollments]
            TE[teaching<br/>assignments, timetable]
            AT[attendance<br/>sessions, records, leave, policies]
            CO[content<br/>files, learning resources]
            AS[assignments<br/>homework, submissions]
            AE[assessment<br/>question bank, assessments, attempts]
            AI[ai<br/>generation jobs, review]
            AN[analytics<br/>read models]
            CM[communication<br/>announcements, notifications, devices]
            AP[auditprivacy<br/>audit, consent, privacy requests]
        end

        subgraph Shared["shared kernel"]
            SH1[auth · tenancy · persistence]
            SH2[files port · messaging/outbox]
            SH3[observability · validation]
        end

        Edge --> Modules
        Modules --> Shared
    end

    Shared --> DB[(MySQL)]
    Shared --> OBJ[(Object storage)]
    CM --> FCM[FCM]
    AI --> LLM[LLM adapter]
```

**Dependency rules** (from `backend-structure.md`)
1. `api` depends on `application`, never on persistence entities.
2. `domain` has no Quarkus, Hibernate or provider dependency.
3. Modules talk through application facades or domain events (outbox), never through another module's entities.
4. Transactions open at use-case boundaries.
5. Every school-scoped repository method requires a resolved `SchoolContext`. There is no generic `findById`.

---

## 3. Request lifecycle and tenant resolution

Every school-scoped request goes through the same server-side checks. Flutter route guards are UX only.

```mermaid
sequenceDiagram
    autonumber
    participant C as Flutter app
    participant Q as Quarkus edge
    participant R as SchoolContextResolver
    participant U as Use case (application)
    participant D as MySQL

    C->>Q: GET /api/v1/students<br/>Authorization: Bearer JWT<br/>X-School-Id: S1
    Q->>Q: Validate JWT signature, issuer, audience, expiry
    alt invalid or missing token
        Q-->>C: 401 Problem (UNAUTHENTICATED)
    end
    Q->>R: resolve(issuer, subject, S1)
    R->>D: users by (oidc_issuer, oidc_subject)
    R->>D: school_memberships (S1, user) + school status
    alt no ACTIVE membership in an ACTIVE school
        R-->>C: 403 Problem (NOT_A_MEMBER / MEMBERSHIP_SUSPENDED)
    end
    R->>R: Build SchoolContext(schoolId, membershipId, roles, permissions)
    Q->>U: invoke(SchoolContext, request)
    U->>U: Check permission (code-defined role → permission map)
    opt parent requesting child data
        U->>D: student_guardians active link check
    end
    U->>D: Tenant-scoped query (WHERE school_id = :ctx)
    D-->>U: rows
    U-->>C: 200 JSON (generated DTO shape)
```

**Invariants enforced here**
- A body `schoolId` is never trusted.
- Membership is checked on every request, so suspension takes effect on the next call (proposed Q-ID-5).
- Parent requests are checked against `student_guardians` for each child.

---

## 4. Sign-in and school selection (`/me`)

After M0.1, `/me` does not need `X-School-Id`. That is what makes this flow possible.

```mermaid
sequenceDiagram
    autonumber
    participant C as Flutter app
    participant I as OIDC provider
    participant Q as Quarkus

    C->>I: Authorization Code + PKCE
    I-->>C: access token (+ refresh, kept in secure storage)
    C->>Q: GET /api/v1/me (Bearer, no X-School-Id)
    Q->>Q: map (issuer, subject) → users row (created on first login)
    Q-->>C: CurrentUser { memberships: [Membership...] }<br/>(ACTIVE memberships of ACTIVE schools only)
    alt 0 memberships
        C->>C: "No school access" screen
    else 1 membership
        C->>C: auto-select school
    else many
        C->>C: school picker
    end
    C->>C: store active schoolId; route by role (/teacher, /parent, ...)
    Note over C,Q: All later calls send X-School-Id = selected school
```

Invitations (ADR-012, **proposed**, pending Q-ID-2) plug in here. The user signs in first, then accepts a one-time token, and only then is a `school_memberships` row created.

---

## 5. Key workflows

### 5.1 File upload (private object storage)

```mermaid
sequenceDiagram
    autonumber
    participant C as Flutter
    participant Q as Quarkus (content)
    participant D as MySQL
    participant O as Object storage

    C->>Q: POST /files/upload-intents {filename, mime, size}
    Q->>D: insert file_assets (status=PENDING, server-generated object_key)
    Q->>O: presign PUT (short TTL)
    Q-->>C: {fileId, uploadUrl}
    C->>O: PUT bytes to signed URL
    C->>Q: POST /files/{fileId}/complete
    Q->>O: HEAD / verify size + sha256
    Q->>D: file_assets status=UPLOADED, scan_status=PENDING
    Q-)Q: outbox → malware scan
    Note over Q,O: Downloads use a fresh short-lived signed URL<br/>after an ownership/visibility check
```

### 5.2 Attendance (teacher-confirmed)

```mermaid
stateDiagram-v2
    [*] --> DRAFT: POST /attendance/sessions<br/>(teacher assigned to section)
    DRAFT --> DRAFT: PUT records (roster = active enrollments)
    DRAFT --> FINALIZED: POST /finalize
    FINALIZED --> REOPENED: correction (reason + permission + audit)<br/>[endpoint deferred to M3-02]
    REOPENED --> FINALIZED: re-finalize
    FINALIZED --> [*]
```

### 5.3 AI question generation (asynchronous, draft only)

```mermaid
sequenceDiagram
    autonumber
    participant T as Teacher (Flutter)
    participant Q as Quarkus (ai)
    participant D as MySQL
    participant W as Worker (outbox consumer)
    participant L as LLM provider

    T->>Q: POST /ai/question-generation-jobs {resourceId, params}
    Q->>D: insert ai_jobs (QUEUED) + outbox_events (same tx)
    Q-->>T: 202 {jobId}
    W->>D: claim outbox event
    W->>L: structured-output request (prompt_version, budget, timeout)
    L-->>W: candidate questions
    W->>D: ai_jobs.result_json, status=NEEDS_REVIEW
    T->>Q: GET /ai/jobs/{jobId} (poll)
    T->>Q: POST /ai/jobs/{jobId}/review (approve / edit / reject)
    Q->>D: insert question_bank_items (ai_job_id set, status=DRAFT/APPROVED)
    Note over T,D: Nothing is published without teacher approval (ADR-006)
```

### 5.4 Notifications

```mermaid
flowchart LR
    EV[Domain event<br/>e.g. announcement published,<br/>attendance alert] --> OB[(outbox_events)]
    OB --> NW[Notification worker]
    NW --> NT[(notifications<br/>durable inbox)]
    NW --> ND[(notification_deliveries)]
    ND --> FCM[FCM push]
    ND -.-> EM[Email / SMS adapter<br/>later]
    NT --> APP[Flutter inbox<br/>GET /notifications]
```

---

## 6. Contract-first pipeline (built in M0)

```mermaid
flowchart LR
    Y[contracts/openapi/<br/>school-platform.yaml<br/>OAS 3.0.3 — source of truth] --> S1[scripts/sync-openapi.sh]
    S1 --> BQ[backend/.../META-INF/openapi.yaml<br/>served at /q/openapi]
    Y --> G[scripts/generate-api-client.sh<br/>OpenAPI Generator dart-dio]
    G --> SDK[frontend/packages/school_api_client<br/>never hand-edited<br/>.openapi-source.sha256]
    Y --> V[scripts/verify-contract-sync.sh<br/>contract.py check + 3.1 lint]
    BQ --> V
    SDK --> V
    V --> CI[GitHub Actions: backend · frontend · contract]
```

---

## 7. Deployment view

```mermaid
flowchart TB
    subgraph Local["Local development (built)"]
        DEV[Quarkus dev mode :8080] --> MY[(mysql:8.4 Compose)]
        DEV --> RD[(redis:7 Compose)]
        TEST[./mvnw test] --> DS[(Dev Services mysql:8.4)]
        FL[flutter run -d chrome] --> DEV
    end

    subgraph Target["Staging / production (planned)"]
        LB[TLS load balancer] --> Q1[Quarkus instance 1]
        LB --> Q2[Quarkus instance N]
        Q1 & Q2 --> MDB[(Managed MySQL 8.4<br/>backups, PITR)]
        Q1 & Q2 --> MRD[(Managed Redis)]
        Q1 & Q2 --> S3[(Private bucket)]
        Q1 & Q2 --> KC[OIDC provider]
        SM[Secret manager] -.-> Q1 & Q2
    end
```

- **Flyway** is the production schema authority (ADR-005). It is still disabled until the M1 `V1__identity_tenancy.sql` migration.
- **Hibernate schema generation** is disabled outside tests.
- **Hosting region, provider and retention** are open questions (`docs/product/OPEN_QUESTIONS.md`).

---

## 8. Cross-cutting concerns

| Concern | Design |
|---|---|
| Multi-tenancy | Shared schema with `school_id` on every school-owned row. Composite `(school_id, id)` foreign keys. Membership is resolved server-side on every request (ADR-003). |
| AuthN | OIDC JWT bearer. The `(issuer, subject)` pair is the identity key (ADR-004 and ADR-011, proposed). |
| AuthZ | Fixed system roles map to a permission set defined in code (ADR-011, proposed). Parent requests also check the guardian link. |
| Idempotency | `idempotency_records` keyed by (school, user, operation, key), for offline-queued writes. |
| Async work | Transactional outbox (`outbox_events`), with retries and a safe error field. |
| Audit | `audit_events` for consequential changes (attendance finalize/correct, role changes, exports). |
| Privacy | No real student data in development, test or LLM prompts. Consent records. Privacy requests. DPDP questions open (Q-PRIV-1/2). |
| Observability | Micrometer/Prometheus metrics, OpenTelemetry tracing, structured logs with a request id and no PII. |
| Offline | Selective (ADR-009). Covers cached content and queued attendance drafts with idempotency keys. |
