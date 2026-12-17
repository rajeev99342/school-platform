package com.acme.schoolplatform.identity.infrastructure.persistence;

import com.acme.schoolplatform.identity.domain.ActiveMembershipRoles;
import com.acme.schoolplatform.identity.domain.SchoolMembershipRepository;
import io.quarkus.hibernate.orm.panache.PanacheRepositoryBase;
import jakarta.enterprise.context.ApplicationScoped;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

@ApplicationScoped
public class PanacheSchoolMembershipRepository
        implements SchoolMembershipRepository, PanacheRepositoryBase<SchoolMembershipEntity, Long> {

    /**
     * One read for access resolution. {@code schools} belongs to schoolconfig, so it is joined here
     * instead of being mapped. LEFT JOIN keeps a membership without roles (it resolves to no access).
     * Platform admins never get school access (Q-ROLE-2), even if a membership row exists.
     */
    static final String ACTIVE_MEMBERSHIP_ROLES = """
            SELECT m.id, r.role_code
            FROM school_memberships m
            JOIN schools s ON s.id = m.school_id
            LEFT JOIN membership_roles r ON r.school_id = m.school_id AND r.membership_id = m.id
            WHERE m.school_id = ?1 AND m.user_id = ?2 AND m.status = 'ACTIVE' AND s.status = 'ACTIVE'
              AND NOT EXISTS (SELECT 1 FROM platform_admins pa WHERE pa.user_id = m.user_id)""";

    @Override
    public Optional<ActiveMembershipRoles> findActiveMembershipRoles(Long schoolId, Long userId) {
        @SuppressWarnings("unchecked")
        List<Object[]> rows = getEntityManager().createNativeQuery(ACTIVE_MEMBERSHIP_ROLES)
                .setParameter(1, schoolId)
                .setParameter(2, userId)
                .getResultList();
        if (rows.isEmpty()) {
            return Optional.empty();
        }
        long membershipId = ((Number) rows.get(0)[0]).longValue();
        List<String> codes = new ArrayList<>(rows.size());
        for (Object[] row : rows) {
            if (membershipId != ((Number) row[0]).longValue()) {
                // (school_id, user_id) is unique; anything else is a broken invariant.
                throw new IllegalStateException("More than one membership for a school and user");
            }
            if (row[1] != null) {
                codes.add((String) row[1]);
            }
        }
        return Optional.of(new ActiveMembershipRoles(schoolId, membershipId, userId, codes));
    }
}
