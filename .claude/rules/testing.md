---
paths:
  - "**/*Test.java"
  - "**/*_test.dart"
  - "**/test/**"
  - "**/integration_test/**"
---
# Testing rules
- Tests must assert business outcomes, not just implementation details.
- Use synthetic school/student/guardian records only.
- Include success, validation failure, unauthorized, forbidden, not-found and conflict cases where relevant.
- Every tenant-scoped feature must include a negative cross-school access test.
- Every mutation with retry semantics must test idempotency or duplicate handling.
- Flutter tests should use repository fakes; do not call live services from unit/widget tests.
- Do not mark work complete based only on compilation. Run the relevant unit, integration and contract checks.
