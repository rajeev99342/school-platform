package com.acme.schoolplatform.shared.auth;

/**
 * Platform-level permissions held by users listed in {@code platform_admins} (Q-ID-4, ADR-017).
 * A separate type from {@link Permission} so it can never satisfy a school permission check.
 * None of these permissions reads student or guardian data (Q-ONB-1).
 */
public enum PlatformPermission {
    /** List and read schools with their default campus (ADR-028; catalogue version 2). */
    SCHOOL_READ,
    SCHOOL_CREATE,
    SCHOOL_UPDATE,
    SCHOOL_STATUS_CHANGE,
    SCHOOL_LEADER_INVITE,
    SCHOOL_STAFF_RECORD_MANAGE,
    SCHOOL_USAGE_AGGREGATE_READ,
    PLATFORM_AUDIT_READ
}
