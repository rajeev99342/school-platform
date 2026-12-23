package com.acme.schoolplatform.auditprivacy.application;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertThrows;

import com.acme.schoolplatform.auditprivacy.domain.AuditEvent;
import com.fasterxml.jackson.databind.ObjectMapper;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import org.junit.jupiter.api.Test;

/** ADR-027: the audit recorder writes allowlisted values only and contact fields by name only. */
class AuditRecorderTest {

    private static final AuditFields FIELDS = new AuditFields(Set.of("name", "board"), Set.of("contactPhone"));
    private static final AuditRecorder.Subject SUBJECT = new AuditRecorder.Subject(1L, 2L, "SCHOOL", 1L);

    private final List<AuditEvent> written = new ArrayList<>();
    private final AuditRecorder recorder = new AuditRecorder(written::add, new ObjectMapper());

    private static Map<String, Object> map(Object... kv) {
        Map<String, Object> m = new HashMap<>();
        for (int i = 0; i < kv.length; i += 2) {
            m.put((String) kv[i], kv[i + 1]);
        }
        return m;
    }

    @Test
    void updateWritesOnlyChangedAllowlistedFields() {
        recorder.record("X_UPDATED", SUBJECT, FIELDS,
                map("name", "Old", "board", "CBSE", "contactPhone", "+919800000001", "secret", "s1"),
                map("name", "New", "board", "CBSE", "contactPhone", "+919800000002", "secret", "s2"), null);
        AuditEvent event = written.get(0);
        assertEquals("X_UPDATED", event.actionCode());
        assertEquals(1L, event.schoolId());
        assertEquals(2L, event.actorUserId());
        assertEquals("SCHOOL", event.entityType());
        assertEquals("{\"name\":\"Old\"}", event.beforeJson());
        assertEquals("{\"changedNameOnlyFields\":[\"contactPhone\"],\"name\":\"New\"}", event.afterJson());
        assertFalse(event.afterJson().contains("+91"));
        assertFalse(event.afterJson().contains("s2"));
    }

    @Test
    void createWritesEveryRecordedFieldAndNoBefore() {
        recorder.record("X_CREATED", SUBJECT, FIELDS, null, map("name", "N", "board", null, "contactPhone", "+91980"),
                Map.of("previousDefaultCampusId", 5L));
        AuditEvent event = written.get(0);
        assertNull(event.beforeJson());
        assertEquals("{\"board\":null,\"changedNameOnlyFields\":[\"contactPhone\"],\"name\":\"N\","
                + "\"previousDefaultCampusId\":5}", event.afterJson());
    }

    @Test
    void clearingANameOnlyFieldIsRecordedByName() {
        recorder.record("X_UPDATED", SUBJECT, FIELDS, map("contactPhone", "+919800000001"),
                map("contactPhone", null), null);
        assertEquals("{\"changedNameOnlyFields\":[\"contactPhone\"]}", written.get(0).afterJson());
    }

    @Test
    void aFieldCannotBeBothRecordedAndNameOnly() {
        assertThrows(IllegalArgumentException.class, () -> new AuditFields(Set.of("a"), Set.of("a")));
    }
}
