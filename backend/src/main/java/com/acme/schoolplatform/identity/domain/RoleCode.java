package com.acme.schoolplatform.identity.domain;

import java.util.Optional;

/**
 * Fixed school role codes (Q-ID-1, ADR-017). Stored in {@code membership_roles.role_code}, whose
 * CHECK compares bytes exactly (V3). {@code PLATFORM_SUPER_ADMIN} is never a school role.
 */
public enum RoleCode {
    SCHOOL_ADMIN,
    PRINCIPAL,
    TEACHER,
    NON_TEACHING_STAFF,
    STUDENT,
    PARENT;

    /** Exact, case-sensitive match; no trimming. Unknown codes are empty, never a default role. */
    public static Optional<RoleCode> fromCode(String code) {
        if (code == null) {
            return Optional.empty();
        }
        for (RoleCode role : values()) {
            if (role.name().equals(code)) {
                return Optional.of(role);
            }
        }
        return Optional.empty();
    }

    /** PRINCIPAL and SCHOOL_ADMIN: a school must always keep at least one ACTIVE holder (Q-ROLE-1). */
    public boolean isSchoolLeader() {
        return this == PRINCIPAL || this == SCHOOL_ADMIN;
    }
}
