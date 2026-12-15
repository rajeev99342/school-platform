---
paths:
  - "database/**/*.sql"
  - "backend/src/main/resources/db/migration/**/*.sql"
---
# Database rules
- `database/reference/schema.sql` is a design reference, not an executable production migration until reviewed and validated on MySQL 8.4.
- All production DDL changes are forward-only, numbered Flyway migrations. Never rewrite a migration after it has been applied.
- All school-owned tables require `school_id`, tenant-aware unique/index keys, and tenant-aware foreign keys where practical.
- Do not rely on foreign keys instead of authorization; both are required.
- Prefer explicit constraints and indexes for real query patterns. Avoid oversized JSON columns for fields used in filtering or joins.
- Test a fresh database migration and an upgrade from the previous schema. Include deterministic seed data only for local/test profiles.
- Do not use destructive DDL or migration repair on production without an explicit recovery plan and approval.
