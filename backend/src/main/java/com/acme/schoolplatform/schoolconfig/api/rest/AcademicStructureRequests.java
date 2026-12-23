package com.acme.schoolplatform.schoolconfig.api.rest;

import com.acme.schoolplatform.shared.validation.FieldErrors;
import java.util.Optional;

/** Request-parameter helpers shared by the academic structure resources (ADR-030). */
final class AcademicStructureRequests {

    private static final String CANONICAL_ID = "[1-9][0-9]{0,15}";
    private static final long MAX_ID = 9007199254740991L;

    private AcademicStructureRequests() {
    }

    /** Null for a malformed path id: it cannot name a row, so the use case answers 404 after the permission check. */
    static Long pathId(String raw) {
        return CampusResource.parseId(raw);
    }

    /** An optional id query parameter; a malformed value is a field error (400), never a 404. */
    static Optional<Long> queryId(String raw, String field, FieldErrors errors) {
        if (raw == null) {
            return Optional.empty();
        }
        if (!raw.matches(CANONICAL_ID) || Long.parseLong(raw) > MAX_ID) {
            errors.add(field, "must be a positive integer no larger than " + MAX_ID);
            return Optional.empty();
        }
        return Optional.of(Long.parseLong(raw));
    }
}
