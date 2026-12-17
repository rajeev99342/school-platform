package com.acme.schoolplatform.identity.infrastructure.persistence;

import jakarta.persistence.Column;
import jakarta.persistence.Embeddable;
import java.io.Serializable;
import java.util.Objects;

/**
 * Composite key of {@code membership_roles}. role_code is a plain string so an unexpected stored
 * value can be read and ignored rather than failing the load.
 */
@Embeddable
public class MembershipRoleId implements Serializable {

    @Column(name = "school_id", nullable = false)
    public Long schoolId;

    @Column(name = "membership_id", nullable = false)
    public Long membershipId;

    @Column(name = "role_code", length = 40, nullable = false)
    public String roleCode;

    public MembershipRoleId() {
    }

    public MembershipRoleId(Long schoolId, Long membershipId, String roleCode) {
        this.schoolId = schoolId;
        this.membershipId = membershipId;
        this.roleCode = roleCode;
    }

    @Override
    public boolean equals(Object o) {
        return o instanceof MembershipRoleId other && Objects.equals(schoolId, other.schoolId)
                && Objects.equals(membershipId, other.membershipId) && Objects.equals(roleCode, other.roleCode);
    }

    @Override
    public int hashCode() {
        return Objects.hash(schoolId, membershipId, roleCode);
    }
}
