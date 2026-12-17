package com.acme.schoolplatform.identity.domain;

import java.util.List;
import java.util.Optional;

/**
 * Read port for GET /me (ADR-020). Cross-school by design: it lists the caller's own memberships in
 * every school, so it is deliberately not part of the school-scoped {@link SchoolMembershipRepository}.
 * The user id must come from the authenticated principal only, never from request input.
 */
public interface CurrentUserReadRepository {

    /** users.display_name; empty when NULL or when the user does not exist. */
    Optional<String> displayName(Long userId);

    /**
     * The user's ACTIVE memberships in ACTIVE schools, with role codes, sorted by school name then
     * school id; empty for a platform admin (Q-ROLE-2, same clause as the X-School-Id check). A
     * membership without role rows is returned with an empty code list.
     */
    List<MembershipSummary> activeMemberships(Long userId);

    /** Whether any ACTIVE membership row exists for the user, whatever the school status. */
    boolean hasActiveMembershipRow(Long userId);
}
