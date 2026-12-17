package com.acme.schoolplatform.identity.application;

import com.acme.schoolplatform.identity.domain.RoleCode;
import com.acme.schoolplatform.identity.domain.RolePermissions;
import java.util.Collections;
import java.util.EnumSet;
import java.util.List;
import java.util.Optional;
import java.util.Set;
import org.jboss.logging.Logger;

/**
 * The one rule deciding whether an ACTIVE membership in an ACTIVE school (already filtered by the
 * repository, together with the platform-admin exclusion) grants school access (ADR-017, ADR-020).
 * Used by both the X-School-Id check ({@link ResolveSchoolAccess}) and GET /me
 * ({@link GetCurrentUser}), so the two can never disagree about which schools a user can use.
 */
final class SchoolAccessRule {

    private static final Logger LOG = Logger.getLogger(SchoolAccessRule.class);

    private SchoolAccessRule() {
    }

    /**
     * The known roles of a membership, in catalogue order, when they grant at least one permission;
     * empty otherwise (no roles, or only unknown codes). Unknown codes are ignored with a warning
     * that carries no identifiers or values.
     */
    static Optional<Set<RoleCode>> grantingRoles(List<String> roleCodes) {
        EnumSet<RoleCode> roles = EnumSet.noneOf(RoleCode.class);
        int unknown = 0;
        for (String code : roleCodes) {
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
        if (RolePermissions.union(roles).isEmpty()) {
            return Optional.empty();
        }
        return Optional.of(Collections.unmodifiableSet(roles));
    }
}
