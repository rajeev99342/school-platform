package com.acme.schoolplatform.schoolconfig.application;

import com.acme.schoolplatform.auditprivacy.application.AuditFields;
import com.acme.schoolplatform.schoolconfig.domain.CampusRepository;
import com.acme.schoolplatform.schoolconfig.domain.RegisteredSchool;
import com.acme.schoolplatform.schoolconfig.domain.SchoolProfileRepository;
import com.acme.schoolplatform.shared.api.ResourceNotFoundException;
import java.util.HashSet;
import java.util.Set;

/** Shared pieces of the platform school operations (ADR-028). */
final class PlatformSchoolRules {

    static final String SCHOOL_STATE_CONFLICT = "SCHOOL_STATE_CONFLICT";
    static final String ACTIVE = "ACTIVE";
    static final String SUSPENDED = "SUSPENDED";
    static final String CLOSED = "CLOSED";
    /** The contract SchoolStatus values. */
    static final Set<String> STATUSES = Set.of(ACTIVE, SUSPENDED, CLOSED);
    static final String DEFAULT_LANGUAGE = "en";

    /** SCHOOL_CREATED: every profile field (contacts by name only) plus code, status and default language. */
    static final AuditFields CREATE_AUDIT_FIELDS;
    /** SCHOOL_STATUS_CHANGED: the status only; the reason goes to audit_events.reason. */
    static final AuditFields STATUS_AUDIT_FIELDS = new AuditFields(Set.of("status"), Set.of());

    static {
        Set<String> recorded = new HashSet<>(SchoolProfilePatcher.AUDIT_FIELDS.recorded());
        recorded.addAll(Set.of("code", "status", "defaultLanguage"));
        CREATE_AUDIT_FIELDS = new AuditFields(recorded, SchoolProfilePatcher.AUDIT_FIELDS.nameOnly());
    }

    private PlatformSchoolRules() {
    }

    /** The school with its default campus; 404 for an unknown (or null, that is malformed) id. */
    static PlatformSchool load(SchoolProfileRepository profiles, CampusRepository campuses, Long schoolId) {
        if (schoolId == null) {
            throw new ResourceNotFoundException();
        }
        RegisteredSchool school = profiles.findRegistered(schoolId).orElseThrow(ResourceNotFoundException::new);
        return PlatformSchool.of(school, campuses.findDefault(schoolId).orElse(null));
    }
}
