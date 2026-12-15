# Definition of Done

A feature is done only when all applicable items are true:

- [ ] PRD requirement IDs and acceptance criteria are linked in the change.
- [ ] Canonical OpenAPI contract updated first when the API changed.
- [ ] Contract copied into Quarkus static OpenAPI resource and Dart SDK regenerated.
- [ ] Database change delivered as a forward-only Flyway migration.
- [ ] Quarkus domain/application/API/persistence boundaries respected.
- [ ] Authentication, school membership, permissions and object-level authorization tested.
- [ ] Cross-school IDOR negative tests included for school-owned resources.
- [ ] Flutter consumes generated SDK through repository/data layer.
- [ ] Loading, empty, error, offline and pending-sync states handled where applicable.
- [ ] Unit/integration/contract/widget tests added and passing.
- [ ] `scripts/verify-contract-sync.sh` passes.
- [ ] Docs and `IMPLEMENTATION_STATUS.md` updated.
- [ ] No secrets, production student data or personally identifiable sample data committed.
- [ ] Build/test commands and any unverified items reported accurately.
