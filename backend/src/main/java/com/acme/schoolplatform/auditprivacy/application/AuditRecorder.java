package com.acme.schoolplatform.auditprivacy.application;

import com.acme.schoolplatform.auditprivacy.domain.AuditEvent;
import com.acme.schoolplatform.auditprivacy.domain.AuditEventWriter;
import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.transaction.Transactional;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.TreeMap;

/**
 * Writes one audit row per successful change, in the caller's transaction (ADR-027): it is
 * {@link Transactional.TxType#MANDATORY}, so the row commits or rolls back with the change. Denied
 * attempts are not audited.
 *
 * <p>The snapshots are filtered through an {@link AuditFields} allowlist. For an update
 * ({@code before} not null) only the changed fields are written; for a create, every recorded
 * field of {@code after}. Name-only fields (contact details) that changed are listed by name under
 * {@value #NAME_ONLY_KEY} in {@code after_json}; their values are never written anywhere.
 */
@ApplicationScoped
public class AuditRecorder {

    public static final String NAME_ONLY_KEY = "changedNameOnlyFields";

    private final AuditEventWriter writer;
    private final ObjectMapper objectMapper;

    public AuditRecorder(AuditEventWriter writer, ObjectMapper objectMapper) {
        this.writer = writer;
        this.objectMapper = objectMapper;
    }

    /** Who did it, in which school, to which entity. */
    public record Subject(Long schoolId, Long actorUserId, String entityType, Long entityId) {

        public Subject {
            Objects.requireNonNull(entityType, "entityType");
        }
    }

    /**
     * @param before the entity's fields before the change, or null for a create
     * @param after  the entity's fields after the change, or null for a removal
     * @param extra  additional allowlisted context for {@code after_json} (for example the id of the
     *               campus that stopped being the default), or null
     */
    @Transactional(Transactional.TxType.MANDATORY)
    public void record(String actionCode, Subject subject, AuditFields fields, Map<String, ?> before,
            Map<String, ?> after, Map<String, ?> extra) {
        record(actionCode, subject, fields, before, after, extra, null);
    }

    /**
     * As {@link #record(String, Subject, AuditFields, Map, Map, Map)}, with the reason the actor
     * gave (stored in {@code audit_events.reason}, at most 500 characters), or null.
     */
    @Transactional(Transactional.TxType.MANDATORY)
    public void record(String actionCode, Subject subject, AuditFields fields, Map<String, ?> before,
            Map<String, ?> after, Map<String, ?> extra, String reason) {
        Map<String, Object> beforeOut = new TreeMap<>();
        Map<String, Object> afterOut = new TreeMap<>();
        List<String> nameOnlyChanged = new ArrayList<>();
        Map<String, Object> b = before == null ? Map.of() : new LinkedHashMap<>(before);
        Map<String, Object> a = after == null ? Map.of() : new LinkedHashMap<>(after);
        for (String field : fields.recorded()) {
            boolean changed = !Objects.equals(b.get(field), a.get(field));
            if (before == null) {
                if (a.containsKey(field)) {
                    afterOut.put(field, a.get(field));
                }
            } else if (changed) {
                beforeOut.put(field, b.get(field));
                if (after != null) {
                    afterOut.put(field, a.get(field));
                }
            }
        }
        for (String field : fields.nameOnly()) {
            boolean changed = before == null ? a.get(field) != null : !Objects.equals(b.get(field), a.get(field));
            if (changed) {
                nameOnlyChanged.add(field);
            }
        }
        if (extra != null) {
            afterOut.putAll(extra);
        }
        if (!nameOnlyChanged.isEmpty()) {
            nameOnlyChanged.sort(null);
            afterOut.put(NAME_ONLY_KEY, nameOnlyChanged);
        }
        writer.append(new AuditEvent(subject.schoolId(), subject.actorUserId(), actionCode, subject.entityType(),
                subject.entityId(), before == null ? null : json(beforeOut), json(afterOut), reason));
    }

    private String json(Map<String, Object> values) {
        try {
            return objectMapper.writeValueAsString(values);
        } catch (JsonProcessingException e) {
            throw new IllegalStateException("Audit snapshot serialisation failed", e);
        }
    }
}
