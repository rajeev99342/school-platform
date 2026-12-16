# ADR-010: Use OpenAPI 3.0.3 for the generated Flutter client

- Status: Accepted
- Date: 2026-12-15

## Context

The canonical API contract drives both the Quarkus static OpenAPI document and the generated Dart/Dio SDK used by Flutter. OpenAPI Generator 7.28.0 reports OpenAPI 3.1 support as beta. Keeping a 3.1-only nullable union type in the contract would make the critical cross-stack generation path depend on beta parsing behavior.

## Decision

Use OpenAPI 3.0.3 for the canonical contract until the pinned generator's 3.1 support is mature and covered by contract-generation tests. Translate the only 3.1-only nullable property (`StudentPatch.dateOfBirth`) to the equivalent OpenAPI 3.0 form: `type: string`, `format: date`, `nullable: true`. Keep all other contract semantics unchanged.

## Consequences

- The contract remains the single source of truth.
- Quarkus serves the static OpenAPI document copied from the canonical file.
- Flutter consumes only the generated Dart/Dio SDK.
- OpenAPI Generator 7.28.0 can use its established OpenAPI 3.0 parsing path.
- If a future feature needs an OpenAPI 3.1-only JSON Schema feature, first evaluate generator support and propose an ADR; do not quietly introduce it.

## References

- OpenAPI Generator compatibility notes: https://github.com/OpenAPITools/openapi-generator
- Quarkus static OpenAPI guide: https://quarkus.io/guides/openapi-swaggerui/

## Enforcement (M0.1)

`scripts/contract.py check` now lints the canonical contract and fails on OAS 3.1-only constructs: `type: 'null'` or type arrays, numeric `exclusiveMinimum`/`exclusiveMaximum`, `const`, `examples` on schemas, `$schema` and `prefixItems`. It requires PyYAML.
