package com.acme.schoolplatform.identity.application;

import com.acme.schoolplatform.identity.domain.ActiveMembershipRoles;
import com.acme.schoolplatform.identity.domain.RolePermissions;
import com.acme.schoolplatform.identity.domain.SchoolMembershipRepository;
import com.acme.schoolplatform.shared.auth.SchoolAccess;
import com.acme.schoolplatform.shared.auth.SchoolAccessResolver;
import io.quarkus.narayana.jta.QuarkusTransaction;
import jakarta.enterprise.context.ApplicationScoped;
import java.util.Optional;

/**
 * M1-03: resolves the caller's permissions in one school (ADR-017). One database read per call, in
 * a new transaction (as {@link ResolveCurrentUser} does), with no cross-request cache, so a status
 * or role change takes effect on the next request.
 */
@ApplicationScoped
public class ResolveSchoolAccess implements SchoolAccessResolver {

    private final SchoolMembershipRepository memberships;

    public ResolveSchoolAccess(SchoolMembershipRepository memberships) {
        this.memberships = memberships;
    }

    @Override
    public Optional<SchoolAccess> resolve(String userId, String schoolId) {
        Optional<Long> user = Ids.canonicalId(userId);
        Optional<Long> school = Ids.canonicalId(schoolId);
        if (user.isEmpty() || school.isEmpty()) {
            return Optional.empty();
        }
        Optional<ActiveMembershipRoles> found = QuarkusTransaction.requiringNew()
                .call(() -> memberships.findActiveMembershipRoles(school.get(), user.get()));
        return found.flatMap(ResolveSchoolAccess::toAccess);
    }

    /**
     * Union of the known roles' permissions, under the rule shared with GET /me
     * ({@link SchoolAccessRule}); a membership left without known roles has no access.
     */
    static Optional<SchoolAccess> toAccess(ActiveMembershipRoles membership) {
        return SchoolAccessRule.grantingRoles(membership.roleCodes())
                .map(roles -> new SchoolAccess(membership.schoolId(), membership.membershipId(),
                        membership.userId(), RolePermissions.union(roles)));
    }
}
