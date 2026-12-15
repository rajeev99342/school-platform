---
name: implement-feature
description: Implement a complete cross-stack school-platform feature from the PRD, keeping OpenAPI, Quarkus, MySQL and Flutter synchronized.
---
# Implement a vertical feature slice

1. Read `CLAUDE.md`, the relevant PRD requirements, architecture ADRs, current implementation status, and relevant existing code.
2. Identify the requirement IDs and acceptance criteria. If none exist, propose them in the PRD before implementation.
3. Decide whether the API or database changes. If API changes are required, update `contracts/openapi/school-platform.yaml` first. If data changes are required, add a forward-only Flyway migration after checking `database/reference/schema.sql`.
4. Implement backend domain/application/resource/persistence layers following the module rules. Enforce tenant, role and object-level authorization.
5. Add backend unit/integration/security/contract tests. Include negative cross-tenant tests for every school-owned resource.
6. Synchronize the static Quarkus OpenAPI file and regenerate the Flutter Dart SDK when the contract changed.
7. Implement Flutter repository/service, Riverpod state/view model, routes and responsive screens. Never call endpoints directly from widgets.
8. Add Flutter repository/view-model/widget tests. Represent loading, empty, error and offline states.
9. Run relevant backend/frontend/contract checks. Fix failures; do not suppress tests or lower lint levels to make the build green.
10. Update `docs/development/IMPLEMENTATION_STATUS.md` and record commands/results, migrations, API changes and any remaining decisions.

Keep the change to one coherent vertical slice. Do not implement unrelated modules in the same batch.
