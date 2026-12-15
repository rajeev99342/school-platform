# Quarkus API

Java 21 + Quarkus 3.40.2.1 LTS stream. Run from this directory with `./mvnw quarkus:dev` (Windows: `mvnw.cmd quarkus:dev`). The wrapper pins Maven 3.9.12 and verifies its checksum.

The static OpenAPI file is synchronized from `../../contracts/openapi/school-platform.yaml` by the root script. Never edit `src/main/resources/META-INF/openapi.yaml` directly.

The dev/test profiles disable OIDC only to allow the empty starter shell to boot. This is not safe for a deployed service. The production profile requires an OIDC issuer and client ID.

Flyway is disabled until the reference schema is reviewed and the first executable migration is created (see `docs/architecture/m0-contract-schema-review.md`).

Tests (`./mvnw test`) use Quarkus Dev Services, which start a throwaway `mysql:8.4` container, so Docker must be running. Dev mode connects to the Compose MySQL using `DB_URL`/`DB_USERNAME`/`DB_PASSWORD` (defaults match `.env.example`). Production has no credential defaults.
