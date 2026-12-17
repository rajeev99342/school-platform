# Toolchain Versions (Research Snapshot: 15 December 2026)

| Tool | Baseline | Notes |
|---|---|---|
| Java | 21 LTS | Quarkus 3.40 requires Java 21+. |
| Quarkus | 3.40.2.1 | Latest 3.40 LTS security patch visible on 15 Dec 2026; always re-check Quarkus release page. |
| Maven | 3.9.x or newer | Create and commit the Maven Wrapper during M0, pinning the chosen Maven 3.9.x distribution; use `./mvnw` / `mvnw.cmd` after that. |
| Flutter | 3.50.3 stable | Patch release shown on 10 Dec 2026; confirm official SDK archive before setup. |
| Dart | 3.14.3 | Bundled with Flutter 3.50.3. |
| MySQL | 8.4 LTS | Local Compose service; production patch version should be managed and updated. |
| Redis | 7.x | Local cache/dev dependency only. |
| Keycloak | 26.8.1 (`quay.io/keycloak/keycloak:26.8.1`) | Local OIDC provider (ADR-014); the version Quarkus 3.40.2.1 Dev Services is tested with. Check for a newer 26.8.x security patch before each milestone. |
| OpenAPI Generator | 7.28.0 | Use the pinned Docker image or exact CLI version for deterministic `dart-dio` generation. The project documents OpenAPI 3.1 parsing as beta; the canonical contract therefore stays on OpenAPI 3.0.3. |
| Python / PyYAML | Python 3.12 / PyYAML 6.x | Required by `scripts/contract.py` (OAS 3.0 lint). CI installs `pyyaml>=6,<7`. |
| flutter_riverpod | ^3.5.0 | State management / dependency injection. |
| go_router | ^18.2.1 | Routing. |
| dio | ^5.11.1 | HTTP client used by generated SDK. |
| flutter_secure_storage | ^11.2.0 | Secure local credential storage; web requires HTTPS or localhost. |

Official references:
- Quarkus releases: https://quarkus.io/releases/
- Quarkus quick start: https://quarkus.io/guides/getting-started/
- Flutter release notes: https://docs.flutter.dev/release/release-notes
- Flutter architecture: https://docs.flutter.dev/app-architecture/recommendations
- OpenAPI Generator install: https://openapi-generator.tech/docs/installation/
- Claude Code project memory: https://code.claude.com/docs/en/memory

These are setup pins, not a promise that these versions remain the latest. Update them deliberately via CI after checking release notes and tests.
