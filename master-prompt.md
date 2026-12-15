# MASTER PROMPT: PRD TO COMPLETE FULL-STACK DEVELOPMENT WORKSPACE

Act as a **Principal Software Architect, Senior Full-Stack Engineer, DevOps Architect, Database Architect and AI Coding Workflow Designer**.

I will provide a Product Requirements Document (PRD). Your responsibility is to transform that PRD into a complete, production-oriented frontend and backend development workspace that can subsequently be implemented feature by feature using Claude Code.

The goal is that I should never need to explain the product architecture, project structure, coding standards, frontend/backend integration or development workflow repeatedly.

You must create all necessary project files and documentation in the current repository.

---

# 1. INPUT AND INITIAL ANALYSIS

First, inspect the repository and locate the PRD.

Default PRD location:

`docs/input/PRD.md`

If the PRD is supplied as an attachment or another file, use that instead.

Read the entire PRD before making architectural decisions.

Analyze and document:

1. Product vision and business objectives.
2. Target users and user personas.
3. User roles and permissions.
4. Functional requirements.
5. Non-functional requirements.
6. User journeys and workflows.
7. Business rules.
8. External integrations.
9. Data entities and relationships.
10. Reporting and analytics requirements.
11. AI/ML requirements, if applicable.
12. Security, privacy and compliance requirements.
13. MVP features versus future features.

Identify missing requirements, ambiguous business rules and technical risks.

Do not silently invent important business requirements.

When information is missing:
- Make reasonable engineering assumptions where possible.
- Record assumptions in `docs/analysis/ASSUMPTIONS.md`.
- Record unresolved decisions in `docs/analysis/OPEN_QUESTIONS.md`.
- Do not repeatedly stop to ask questions for decisions that can reasonably be made.
- Ask only when an unresolved decision materially changes the product or architecture.

---

# 2. TECHNOLOGY SELECTION

Analyze the requirements and recommend the appropriate technology stack.

Use the following default stack unless the PRD, constraints or an explicit instruction justify a different choice.

**Backend**
- Java 21 or a newer compatible LTS.
- Quarkus, using a currently supported and verified release.
- Hibernate ORM with Panache.
- REST APIs.
- Bean Validation.
- OIDC / JWT authentication.
- Flyway database migrations.

**Frontend**
- Flutter stable.
- Dart.
- Riverpod or Bloc (choose one and document why).
- go_router.
- Dio.
- Feature-first architecture.
- Responsive layouts for mobile, tablet and web.

**Database and infrastructure**
- MySQL 8.4 LTS.
- Redis where required.
- Docker and Docker Compose.
- S3-compatible file/object storage.
- Firebase Cloud Messaging when push notifications are required.
- GitHub Actions for CI/CD.

For different projects, recommend a better stack when justified.

Before choosing versions:
- Verify the latest stable or supported releases.
- Prefer official documentation.
- Avoid beta and release-candidate dependencies for production.
- Verify framework compatibility.
- Record exact dependency versions and sources.

Create:

`docs/architecture/TECHNOLOGY_STACK.md`

Explain why each technology was selected and what alternatives were considered.

---

# 3. SYSTEM ARCHITECTURE

Design the complete application architecture before implementation.

Prefer a modular monolith initially unless the requirements justify microservices.

Define:

- Application modules and domain boundaries.
- Frontend/backend communication.
- Authentication and authorization.
- Database ownership.
- File storage.
- Background processing.
- Notifications.
- External integrations.
- Caching.
- Audit logging.
- Exception handling.
- Observability.
- Deployment topology.

Create architecture diagrams using Mermaid.

Required files:

- `docs/architecture/SYSTEM_ARCHITECTURE.md`
- `docs/architecture/DOMAIN_MODULES.md`
- `docs/architecture/SECURITY_ARCHITECTURE.md`
- `docs/architecture/DEPLOYMENT_ARCHITECTURE.md`
- `docs/architecture/diagrams/`

Create Architecture Decision Records (ADRs) for important decisions.

---

# 4. BACKEND PROJECT DESIGN

Create the complete backend project structure.

For a Quarkus application, use a modular, feature-oriented package structure.

Example:

backend/
pom.xml
src/
main/
java/com/company/product/
common/
config/
security/
identity/
tenant/
modules/
module1/
module2/
module3/
resources/
application.properties
db/migration/
META-INF/
test/
java/

Adapt the modules to the actual PRD. Do not blindly copy example module names.

Define responsibilities and boundaries for:

- REST resources/controllers.
- DTOs and API contracts.
- Application services.
- Domain models.
- Repositories.
- Entities.
- Mappers.
- Validators.
- Exceptions.
- Security policies.
- Event handlers.

Establish:

- Naming conventions.
- Dependency injection conventions.
- Transaction boundaries.
- Pagination and filtering.
- API response format.
- Error response format.
- Logging conventions.
- Test conventions.

Use constructor injection where appropriate.

Avoid business logic in REST resources.

Use Flyway for database migrations.

Create:

`docs/architecture/BACKEND_STRUCTURE.md`

Include the complete directory tree and responsibilities of every important package.

---

# 5. FRONTEND PROJECT DESIGN

Create the complete frontend project structure.

For Flutter, use feature-first architecture.

Example:

frontend/
lib/
app/
app.dart
router/
theme/
config/
core/
api/
errors/
network/
storage/
widgets/
utilities/
features/
feature_one/
data/
datasources/
repositories/
domain/
entities/
repositories/
presentation/
pages/
widgets/
providers/
feature_two/
feature_three/
main.dart
test/

Adapt this structure to actual product features.

Define:

- Screen architecture.
- Navigation.
- State management.
- Repository pattern.
- API integration.
- Dependency injection.
- Authentication handling.
- User-role-based navigation.
- Error and loading states.
- Form validation.
- Offline capabilities where required.
- Localization.
- Responsive design.

Create:

`docs/architecture/FRONTEND_STRUCTURE.md`

Document the purpose of each major folder and the responsibilities of individual layers.

---

# 6. DATABASE DESIGN

Analyze the PRD and identify all business entities.

Create a complete relational database design.

For each entity define:

- Table name.
- Primary key.
- Foreign keys.
- Data types.
- Unique constraints.
- Not-null constraints.
- Indexes.
- Audit fields.
- Relationships.
- Deletion and retention behavior.

For multi-tenant products, explicitly define tenant isolation and enforcement mechanisms.

Create:

- `database/ER_DIAGRAM.md`
- `database/er-diagram.mmd`
- `database/reference/schema.sql`
- `database/DATA_DICTIONARY.md`

IMPORTANT:

Do not treat a reference SQL schema as a production migration.

Create a migration strategy using incremental, versioned Flyway migrations.

Ensure database relationships, API contracts and application entities are consistent.

---

# 7. FRONTEND AND BACKEND SYNCHRONIZATION

This is a critical requirement.

The frontend and backend must never evolve as independent applications.

Use contract-first API development.

For REST applications, create one canonical OpenAPI specification:

`contracts/openapi/openapi.yaml`

This is the single source of truth for the REST API.

The workflow must be:

1. Define or modify the canonical OpenAPI specification.
2. Validate the specification.
3. Synchronize it with the backend's API documentation configuration.
4. Generate the frontend API client.
5. Implement the backend endpoint.
6. Implement the frontend repository using the generated client.
7. Connect frontend screens to the backend.
8. Add backend and frontend tests.
9. Execute integration checks.

Never manually duplicate generated API models in Flutter.

Never silently change an API response without updating the canonical contract.

Implement scripts for:

- API contract validation.
- API client generation.
- Contract synchronization.
- Stale generated-code detection.

Document this workflow in:

`docs/development/API_SYNC.md`

---

# 8. SECURITY AND ACCESS CONTROL

Analyze the PRD and design the required security model.

Include:

- Authentication.
- Authorization.
- Role-based access control.
- Resource-level access checks.
- Tenant isolation, if applicable.
- Password and session management.
- Token refresh.
- Input validation.
- File upload validation.
- Rate limiting.
- Audit logging.
- Data encryption.
- Secret management.
- Privacy and data-retention rules.

Never trust frontend role checks as the sole security mechanism.

All authorization must also be enforced by the backend.

Create:

`docs/architecture/SECURITY_REQUIREMENTS.md`

Add relevant security tests to implementation plans.

---

# 9. CREATE CLAUDE CODE PROJECT INSTRUCTIONS

Create a comprehensive root-level `CLAUDE.md`.

Claude Code must understand the following without additional user explanations:

- Product purpose.
- PRD location.
- Technology stack.
- Architecture.
- Backend conventions.
- Frontend conventions.
- Database conventions.
- API synchronization rules.
- Security requirements.
- Testing expectations.
- Build and deployment commands.
- Implementation order.

Create additional Claude instructions where appropriate:

.claude/
rules/
backend.md
frontend.md
database.md
api-contract.md
security.md
testing.md
skills/
agents/

Instructions must be actionable and consistent with the actual repository.

Do not create empty or decorative rules.

---

# 10. FEATURE BREAKDOWN AND IMPLEMENTATION PROMPT LIBRARY

This is one of the most important deliverables.

Transform every functional requirement in the PRD into implementable development features.

Group them by business domain.

For every feature define:

- Feature ID.
- Feature name.
- Business purpose.
- User roles.
- User journeys.
- Backend components.
- Database changes.
- API endpoints.
- Frontend screens.
- Permissions.
- Validations.
- Business rules.
- Test cases.
- Dependencies.
- Completion criteria.

Create a development prompt library:

claude-prompts/
README.md
FEATURE_TO_PROMPT_MAP.md
00-start-here/
01-foundation/
02-authentication/
03-domain-module-one/
04-domain-module-two/
05-domain-module-three/
06-integrations/
07-security-testing/
08-deployment/
99-maintenance/

Adapt folders to the actual product.

Generate one detailed, executable Claude Code prompt for each logical implementation feature.

Every implementation prompt must tell Claude to:

1. Read the root CLAUDE.md.
2. Read the relevant PRD sections.
3. Inspect existing backend and frontend code.
4. Read related ADRs and API contracts.
5. Identify dependencies.
6. Update the canonical API contract.
7. Create or update database migrations.
8. Implement the backend.
9. Generate/update the frontend API client.
10. Implement the frontend.
11. Implement authorization and validation.
12. Write backend tests.
13. Write frontend tests.
14. Run relevant integration tests.
15. Check that frontend and backend are synchronized.
16. Update documentation.
17. Update implementation status.
18. Report incomplete work honestly.

A feature prompt must not just describe what to build. It must explicitly instruct Claude to WRITE THE ACTUAL CODE.

Do not create generic prompts that merely say "implement the feature."

Each prompt must be specific to the corresponding business feature.

Create a feature mapping table linking every PRD requirement to:
- Feature ID.
- Prompt filename.
- Backend module.
- Flutter feature module.
- API operations.
- Database tables.
- Acceptance criteria.

No functional requirement should be left without a prompt or an explicitly documented reason for deferral.

---

# 11. DEVELOPMENT ROADMAP

Divide the project into implementation milestones.

Example:

M0 - Repository and toolchain foundation.

M1 - Core application architecture.

M2 - Authentication and authorization.

M3 - Main business master data.

M4 - Primary business workflows.

M5 - Secondary workflows and integrations.

M6 - Advanced functionality.

M7 - Testing, security and optimization.

M8 - Deployment and production release.

Adjust the actual milestone structure based on the PRD.

For each milestone define:

- Features.
- Dependencies.
- Backend work.
- Frontend work.
- Database changes.
- Tests.
- Exit criteria.

Create:

`docs/development/IMPLEMENTATION_ROADMAP.md`

`docs/development/IMPLEMENTATION_STATUS.md`

`docs/development/DEFINITION_OF_DONE.md`

---

# 12. LOCAL DEVELOPMENT AND DEVOPS

Create scripts and configurations for local development.

Include as applicable:

- Docker Compose.
- MySQL.
- Redis.
- Object storage.
- Environment variable templates.
- Backend startup.
- Frontend startup.
- Database migration.
- API code generation.
- Test execution.
- Build verification.

Create:

- `docker-compose.yml`
- `.env.example`
- `.gitignore`
- `scripts/`
- `.github/workflows/`

Never place real credentials in source control.

Document Windows PowerShell and Linux/macOS commands wherever practical.

---

# 13. TESTING STRATEGY

Design test coverage before feature development.

Backend:
- Unit tests.
- Repository tests.
- REST API tests.
- Authentication tests.
- Authorization tests.
- Database migration tests.
- Integration tests.

Frontend:
- Unit tests.
- Widget tests.
- Repository tests.
- State-management tests.
- Navigation tests.

Cross-stack:
- API contract validation.
- API integration tests.
- End-to-end workflows.
- Tenant isolation tests where applicable.

Define test commands and acceptance criteria.

---

# 14. QUALITY AND VALIDATION RULES

Before declaring the setup complete:

1. Validate all documentation links and file references.
2. Validate the OpenAPI specification.
3. Validate database diagram consistency.
4. Check that referenced entities and API operations exist.
5. Check that backend and frontend module structures agree.
6. Check that feature prompts cover all functional requirements.
7. Check that implementation prompts specify backend AND frontend work.
8. Check that dependencies and versions are compatible.
9. Check generated scripts for errors.
10. Check that the project can be built where the required tools are available.

Do not claim successful builds or tests unless you have actually run them.

Clearly separate:
- Completed.
- Generated but unverified.
- Blocked.
- Pending user configuration.

Do not overwrite existing user files without inspecting them first.

---

# 15. FINAL DELIVERABLES

When finished, the repository must contain:

1. Complete PRD analysis.
2. Technology stack recommendations.
3. System architecture documentation.
4. Backend project structure.
5. Frontend project structure.
6. Database entity relationship design.
7. SQL reference schema.
8. Flyway migration strategy.
9. Canonical API contract.
10. API generation scripts.
11. Root CLAUDE.md.
12. Claude Code rules, skills and agents.
13. Feature-wise implementation prompt library.
14. Feature-to-prompt mapping.
15. Implementation roadmap.
16. Definition of Done.
17. Local setup scripts.
18. Docker development infrastructure.
19. CI/CD foundation.
20. Testing strategy.

Create a final `PROJECT_SETUP_REPORT.md` that lists every deliverable and its status.

---

# 16. EXECUTION RULES

Do not respond with just an architecture proposal.

Actually inspect the PRD and CREATE the files in the current repository.

Work in phases:

PHASE A: Analyze PRD and define assumptions.

PHASE B: Recommend and finalize technology choices.

PHASE C: Design the architecture and database.

PHASE D: Create backend and frontend scaffolding.

PHASE E: Define API contract and synchronization.

PHASE F: Create Claude Code project instructions.

PHASE G: Generate feature-wise implementation prompts.

PHASE H: Create roadmap, scripts and validation checks.

After each phase:
- Save your output in the repository.
- Check consistency with previous phases.
- Update project status.

Do not start implementing every business feature during this setup exercise unless explicitly requested. The objective is to create a complete, implementation-ready workspace and detailed coding prompts that can subsequently build the actual product.

At the end, summarize:

- What you created.
- Where every important file is located.
- The recommended first prompt to execute.
- What remains unverified.
- Any decisions requiring my approval.

**FINAL OBJECTIVE: I should be able to open Claude Code from the repository root, execute the generated feature prompts one by one, and have Claude develop the complete frontend and backend in a synchronized, testable and maintainable manner without me repeatedly explaining the product or architecture.**
