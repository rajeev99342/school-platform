---
paths:
  - "backend/**"
  - "frontend/**"
  - "contracts/**"
  - "database/**"
---
# Security and child-data rules
- Treat all student, guardian, attendance, assessment and learning data as sensitive.
- Enforce authentication, school membership, permission and object-level ownership on every protected backend use case.
- Test IDOR attempts by swapping school, student, section, assignment, submission and file IDs.
- Parent access is permitted only through an active guardian–student link and per-link communication permissions.
- Store tokens only in secure platform storage. Never log authorization headers, tokens, student answers or guardian contact details.
- File access uses short-lived signed URLs issued only after ownership/permission checks; enforce MIME type, size and scanning state.
- AI requests use minimum necessary content, redact unrelated personal data, record model/prompt versions and require teacher review before publication.
- Keep biometric/face recognition out of MVP. Do not add it without a separate approved privacy/legal design.
