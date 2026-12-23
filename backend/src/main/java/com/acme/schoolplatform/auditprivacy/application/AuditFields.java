package com.acme.schoolplatform.auditprivacy.application;

import java.util.Set;

/**
 * The field allowlist of one audited entity type (ADR-027). Only {@code recorded} fields are
 * written with their values. A {@code nameOnly} field (contact phone, email) is never written with
 * a value: when it changed, only its name is listed under {@value AuditRecorder#NAME_ONLY_KEY}.
 * Every other field is dropped.
 */
public record AuditFields(Set<String> recorded, Set<String> nameOnly) {

    public AuditFields {
        recorded = Set.copyOf(recorded);
        nameOnly = Set.copyOf(nameOnly);
        for (String name : nameOnly) {
            if (recorded.contains(name)) {
                throw new IllegalArgumentException("A field cannot be both recorded and name-only");
            }
        }
    }
}
