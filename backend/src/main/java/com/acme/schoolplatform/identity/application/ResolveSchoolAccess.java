package com.acme.schoolplatform.identity.application;

import com.acme.schoolplatform.identity.domain.ActiveMembershipRoles;
import com.acme.schoolplatform.identity.domain.RoleCode;
import com.acme.schoolplatform.identity.domain.RolePermissions;
import com.acme.schoolplatform.identity.domain.SchoolMembershipRepository;
import com.acme.schoolplatform.shared.auth.Permission;
import com.acme.schoolplatform.shared.auth.SchoolAccess;
import com.acme.schoolplatform.shared.auth.SchoolAccessResolver;
import io.quarkus.narayana.jta.QuarkusTransaction;
import jakarta.enterprise.context.ApplicationScoped;
import java.util.EnumSet;
import java.util.Optional;
import java.util.Set;
import org.jboss.logging.Logger;

/**
 * M1-03: resolves the caller's permissions in one school (ADR-017). One database read per call, in
 * a new transaction (as {@link ResolveCurrentUser} does), with no cross-request cache, so a status
 * or role change takes effect on the next request.
 */
@ApplicationScoped
public class ResolveSchoolAccess implements SchoolAccessResolver {

    private static final Logger LOG = Logger.getLogger(ResolveSchoolAccess.class);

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
     * Union of the known roles' permissions. Unknown codes are ignored with a warning that carries no
     * identifiers or values; a membership left without known roles has no access.
     */
    static Optional<SchoolAccess> toAccess(ActiveMembershipRoles membership) {
        EnumSet<RoleCode> roles = EnumSet.noneOf(RoleCode.class);
        int unknown = 0;
        for (String code : membership.roleCodes()) {
            Optional<RoleCode> role = RoleCode.fromCode(code);
            if (role.isPresent()) {
                roles.add(role.get());
            } else {
                unknown++;
            }
        }
        if (unknown > 0) {
            LOG.warnf("Ignored %d unknown school role code(s) on a membership (catalogue v%d)", unknown,
                    RolePermissions.VERSION);
        }
        Set<Permission> permissions = RolePermissions.union(roles);
        if (permissions.isEmpty()) {
            return Optional.empty();
        }
        return Optional.of(new SchoolAccess(membership.schoolId(), membership.membershipId(), membership.userId(),
                permissions));
    }
}
