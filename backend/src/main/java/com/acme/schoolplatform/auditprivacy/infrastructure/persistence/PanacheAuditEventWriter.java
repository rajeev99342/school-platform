package com.acme.schoolplatform.auditprivacy.infrastructure.persistence;

import com.acme.schoolplatform.auditprivacy.domain.AuditEvent;
import com.acme.schoolplatform.auditprivacy.domain.AuditEventWriter;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.persistence.EntityManager;

/**
 * Appends to the Flyway-owned {@code audit_events} table (V1) with one INSERT in the current
 * transaction. A native statement rather than an entity: the table is append-only (the production
 * runtime user has INSERT/SELECT only), so there is nothing to load, update or version, and
 * {@code occurred_at} and {@code outcome} keep their database defaults (UTC, SUCCESS).
 */
@ApplicationScoped
public class PanacheAuditEventWriter implements AuditEventWriter {

    static final String INSERT = """
            INSERT INTO audit_events
              (school_id, actor_user_id, action_code, entity_type, entity_id, before_json, after_json, reason)
            VALUES (?1, ?2, ?3, ?4, ?5, CAST(?6 AS JSON), CAST(?7 AS JSON), ?8)""";

    private final EntityManager entityManager;

    public PanacheAuditEventWriter(EntityManager entityManager) {
        this.entityManager = entityManager;
    }

    @Override
    public void append(AuditEvent event) {
        entityManager.createNativeQuery(INSERT)
                .setParameter(1, event.schoolId())
                .setParameter(2, event.actorUserId())
                .setParameter(3, event.actionCode())
                .setParameter(4, event.entityType())
                .setParameter(5, event.entityId())
                .setParameter(6, event.beforeJson())
                .setParameter(7, event.afterJson())
                .setParameter(8, event.reason())
                .executeUpdate();
    }
}
