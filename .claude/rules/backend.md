---
paths:
  - "backend/**/*.java"
  - "backend/**/*.xml"
  - "backend/src/main/resources/**/*.properties"
---
# Quarkus backend rules
- Use package root `com.acme.schoolplatform` and domain-aligned modules from `docs/architecture/backend-structure.md`.
- Keep layering strict: REST resource → application use case/query → domain → repository port → infrastructure adapter.
- REST resources must be thin: parse/validate HTTP input, call application layer, map response.
- Do not expose JPA/Panache entities as API DTOs. Use request/response DTOs.
- Keep Panache APIs inside `infrastructure/persistence`; domain and application modules must not import Panache.
- Use constructor injection where practical, `@Transactional` at application use-case boundaries, Bean Validation at input boundaries, and explicit mapping.
- Use `Long` ids (`BIGINT AUTO_INCREMENT`, ADR-018) consistently with the reference schema; never generate ids in the application, and never rely on an id being hard to guess. Respect school timezone for school dates and UTC instants for timestamps.
- Tenant scope must be enforced in application services and tenant-aware repository methods, not just URL filters.
- Never use `quarkus.hibernate-orm.schema-management.strategy=update` outside throwaway experiments. Flyway is the schema authority.
- Do not disable authentication/authorization in production. Path-only security rules are insufficient; authorize operation and target object.
- Add unit tests for domain/application rules, integration tests for persistence, and negative cross-tenant/role tests for protected operations.
