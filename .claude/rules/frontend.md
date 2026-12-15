---
paths:
  - "frontend/**/*.dart"
  - "frontend/pubspec.yaml"
---
# Flutter frontend rules
- One Flutter app with role-aware route groups; do not fork role-specific apps.
- Follow the Flutter UI/data separation: screens/widgets are views; Riverpod view models/controllers own UI logic; repositories own data access; services wrap platform/API capabilities.
- Use Riverpod for state/dependency injection, go_router for routing, Dio for transport, and platform-secure storage for tokens.
- All API calls must go through `frontend/packages/school_api_client` via a repository adapter. Never hard-code REST paths or hand-maintain API DTOs.
- Keep generated SDK code unchanged. Put app-specific mapping and error handling in `frontend/lib/core` and feature repositories.
- Use immutable state and unidirectional data flow. Keep domain/business rules out of widget build methods.
- Role route guards are for UX only; backend authorization remains authoritative.
- Show clear loading, empty, error, offline and pending-sync states. A queued attendance edit must never appear finalized before server acknowledgement.
- Support adaptive mobile/tablet/web layouts. Paginate and filter large admin lists on the server.
- Add unit tests for repositories/view models and widget tests for important screens. Do not add packages without checking platform compatibility and maintenance status.
