package com.acme.schoolplatform.identity.infrastructure.persistence;

import com.acme.schoolplatform.identity.domain.CurrentUserReadRepository;
import com.acme.schoolplatform.identity.domain.MembershipSummary;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.persistence.EntityManager;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Optional;
import java.util.Set;

@ApplicationScoped
public class PanacheCurrentUserReadRepository implements CurrentUserReadRepository {

    static final String DISPLAY_NAME = "SELECT u.display_name FROM users u WHERE u.id = ?1";

    /**
     * Same membership/school/platform-admin clauses as
     * {@link PanacheSchoolMembershipRepository#ACTIVE_MEMBERSHIP_ROLES}, for every school of the user.
     * {@code schools} belongs to schoolconfig, so it is joined here instead of being mapped. LEFT JOIN
     * keeps a membership without roles (the application rule then hides it).
     */
    static final String ACTIVE_MEMBERSHIPS = """
            SELECT m.id, m.school_id, s.name, r.role_code
            FROM school_memberships m
            JOIN schools s ON s.id = m.school_id
            LEFT JOIN membership_roles r ON r.school_id = m.school_id AND r.membership_id = m.id
            WHERE m.user_id = ?1 AND m.status = 'ACTIVE' AND s.status = 'ACTIVE'
              AND NOT EXISTS (SELECT 1 FROM platform_admins pa WHERE pa.user_id = m.user_id)
            ORDER BY s.name, s.id, r.role_code""";

    static final String ACTIVE_MEMBERSHIP_ROW =
            "SELECT COUNT(*) FROM school_memberships m WHERE m.user_id = ?1 AND m.status = 'ACTIVE'";

    private final EntityManager entityManager;

    public PanacheCurrentUserReadRepository(EntityManager entityManager) {
        this.entityManager = entityManager;
    }

    @Override
    public Optional<String> displayName(Long userId) {
        List<?> rows = entityManager.createNativeQuery(DISPLAY_NAME).setParameter(1, userId).getResultList();
        return rows.isEmpty() ? Optional.empty() : Optional.ofNullable((String) rows.get(0));
    }

    @Override
    public List<MembershipSummary> activeMemberships(Long userId) {
        @SuppressWarnings("unchecked")
        List<Object[]> rows = entityManager.createNativeQuery(ACTIVE_MEMBERSHIPS)
                .setParameter(1, userId)
                .getResultList();
        List<MembershipSummary> result = new ArrayList<>();
        Set<Long> seenSchools = new HashSet<>();
        Long membershipId = null;
        Long schoolId = null;
        String schoolName = null;
        List<String> codes = new ArrayList<>();
        for (Object[] row : rows) {
            long rowMembership = ((Number) row[0]).longValue();
            if (membershipId == null || membershipId != rowMembership) {
                if (membershipId != null) {
                    result.add(new MembershipSummary(schoolId, membershipId, schoolName, codes));
                }
                membershipId = rowMembership;
                schoolId = ((Number) row[1]).longValue();
                schoolName = (String) row[2];
                codes = new ArrayList<>();
                if (!seenSchools.add(schoolId)) {
                    // (school_id, user_id) is unique and rows are ordered by school; anything else is a broken invariant.
                    throw new IllegalStateException("More than one membership for a school and user");
                }
            }
            if (row[3] != null) {
                codes.add((String) row[3]);
            }
        }
        if (membershipId != null) {
            result.add(new MembershipSummary(schoolId, membershipId, schoolName, codes));
        }
        return result;
    }

    @Override
    public boolean hasActiveMembershipRow(Long userId) {
        Object count = entityManager.createNativeQuery(ACTIVE_MEMBERSHIP_ROW).setParameter(1, userId)
                .getSingleResult();
        return ((Number) count).longValue() > 0;
    }
}
