package com.acme.schoolplatform.identity.application;

import com.acme.schoolplatform.identity.domain.CurrentUserReadRepository;
import com.acme.schoolplatform.identity.domain.MembershipSummary;
import com.acme.schoolplatform.identity.domain.PlatformAdminRepository;
import com.acme.schoolplatform.identity.domain.RoleCode;
import com.acme.schoolplatform.shared.auth.CurrentPrincipal;
import io.quarkus.narayana.jta.QuarkusTransaction;
import jakarta.enterprise.context.ApplicationScoped;
import java.util.ArrayList;
import java.util.List;
import java.util.Objects;
import java.util.Optional;
import java.util.Set;
import java.util.concurrent.atomic.AtomicBoolean;
import org.jboss.logging.Logger;

/**
 * M1-05 / ADR-020: the caller's profile and the schools they can use right now. Takes no input: the
 * user id comes from {@link CurrentPrincipal} only. A membership is listed only when
 * {@link SchoolAccessRule} (the rule behind the X-School-Id check) grants access, so /me and the
 * tenant filter never disagree. One read in a new transaction, no cross-request cache.
 */
@ApplicationScoped
public class GetCurrentUser {

    private static final Logger LOG = Logger.getLogger(GetCurrentUser.class);
    private static final AtomicBoolean STRAY_MEMBERSHIP_WARNED = new AtomicBoolean();

    /** What GET /me returns; roles are known codes in catalogue order. */
    public record CurrentUser(Long userId, String fullName, boolean platformAdmin, List<SchoolMembership> memberships) {

        public CurrentUser {
            Objects.requireNonNull(userId, "userId");
            memberships = List.copyOf(memberships);
        }
    }

    public record SchoolMembership(Long schoolId, String schoolName, List<RoleCode> roles) {

        public SchoolMembership {
            Objects.requireNonNull(schoolId, "schoolId");
            Objects.requireNonNull(schoolName, "schoolName");
            roles = List.copyOf(roles);
        }
    }

    private final CurrentPrincipal currentPrincipal;
    private final CurrentUserReadRepository reads;
    private final PlatformAdminRepository platformAdmins;

    public GetCurrentUser(CurrentPrincipal currentPrincipal, CurrentUserReadRepository reads,
            PlatformAdminRepository platformAdmins) {
        this.currentPrincipal = currentPrincipal;
        this.reads = reads;
        this.platformAdmins = platformAdmins;
    }

    public CurrentUser execute() {
        Long userId = currentPrincipal.get().userId();
        return QuarkusTransaction.requiringNew().call(() -> read(userId));
    }

    private CurrentUser read(Long userId) {
        String fullName = reads.displayName(userId).orElse(null);
        // Same source as PlatformAccessResolver; never token claims.
        if (platformAdmins.isPlatformAdmin(userId)) {
            if (reads.hasActiveMembershipRow(userId) && STRAY_MEMBERSHIP_WARNED.compareAndSet(false, true)) {
                // Once per process: /me is called often and the log carries no identifiers.
                LOG.warn("A platform admin has an ACTIVE school membership (Q-ROLE-2); it is not listed");
            }
            return new CurrentUser(userId, fullName, true, List.of());
        }
        List<SchoolMembership> memberships = new ArrayList<>();
        for (MembershipSummary summary : reads.activeMemberships(userId)) {
            Optional<Set<RoleCode>> roles = SchoolAccessRule.grantingRoles(summary.roleCodes());
            roles.ifPresent(r -> memberships.add(
                    new SchoolMembership(summary.schoolId(), summary.schoolName(), List.copyOf(r))));
        }
        return new CurrentUser(userId, fullName, false, memberships);
    }
}
