# First Claude Code Session — Paste This Prompt

You are the lead engineer for this repository. Read `CLAUDE.md` first, then inspect the repository and the implementation plan. Do not ask me to repeat product requirements; the PRD, architecture decisions, OpenAPI contract and database reference are already in the repository.

Work in small, reviewable steps. Start with M0 only:

1. Verify installed Java, Maven, Flutter/Dart, Docker Compose and OpenAPI Generator versions. Create and commit the Maven Wrapper pinned to a selected Maven 3.9.x release if it is missing. Do not change the pinned technology versions without explaining why.
2. Inspect the OpenAPI contract and reference SQL. Report any contradictions, missing API operations/schemas, and schema/API mismatches that would block M0/M1. Record unresolved product-policy questions in `docs/product/OPEN_QUESTIONS.md`.
3. Complete the local project foundations: ensure Quarkus and Flutter boot, MySQL/Redis compose services work, the static OpenAPI is identical to the canonical contract, Dart SDK generation works, and backend/frontend validation commands are reproducible.
4. Review Flyway conversion feasibility, but do not copy the reference SQL into a production migration until ordering, MySQL syntax, foreign keys and tenancy constraints have been reviewed and tested.
5. Add or correct CI checks for backend tests, Flutter analyze/tests and contract synchronization.
6. Update `docs/development/IMPLEMENTATION_STATUS.md` with exact command outputs and mark only verified tasks complete.

Do not implement student/teacher business features yet. Do not introduce microservices. Do not hard-code secrets or real student data. Do not disable security outside local development. If a tool is unavailable, tell me exactly which prerequisite is missing and finish all work that does not depend on it.

After M0, stop and summarize the completed setup, checks, blockers and the next smallest task in M1. Do not automatically implement the whole product in one run.
