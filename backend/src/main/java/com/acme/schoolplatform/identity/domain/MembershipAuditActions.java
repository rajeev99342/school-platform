package com.acme.schoolplatform.identity.domain;

/**
 * Audit action codes for membership changes (ADR-017). M1-03 only defines them; M2-03 writes them
 * in the same transaction as the change (including denied attempts), with ids and role codes only.
 */
public final class MembershipAuditActions {

    public static final String MEMBERSHIP_ROLE_GRANTED = "MEMBERSHIP_ROLE_GRANTED";
    public static final String MEMBERSHIP_ROLE_REVOKED = "MEMBERSHIP_ROLE_REVOKED";
    public static final String MEMBERSHIP_STATUS_CHANGED = "MEMBERSHIP_STATUS_CHANGED";

    private MembershipAuditActions() {
    }
}
