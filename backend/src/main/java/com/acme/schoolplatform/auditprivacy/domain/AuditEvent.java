package com.acme.schoolplatform.auditprivacy.domain;

import java.util.Objects;

/**
 * One successful change to append to {@code audit_events} (V1). {@code beforeJson} and
 * {@code afterJson} are already filtered through a field allowlist and never hold contact values,
 * tokens or answers (ADR-015, ADR-027).
 */
public record AuditEvent(Long schoolId, Long actorUserId, String actionCode, String entityType, Long entityId,
        String beforeJson, String afterJson, String reason) {

    public AuditEvent {
        Objects.requireNonNull(actionCode, "actionCode");
        Objects.requireNonNull(entityType, "entityType");
    }

    /** An event without a reason. */
    public AuditEvent(Long schoolId, Long actorUserId, String actionCode, String entityType, Long entityId,
            String beforeJson, String afterJson) {
        this(schoolId, actorUserId, actionCode, entityType, entityId, beforeJson, afterJson, null);
    }
}
