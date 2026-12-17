package com.acme.schoolplatform.shared.auth;

import com.acme.schoolplatform.shared.api.ApiProblemException;

/**
 * The caller has no access to the requested school context. One fixed 403 problem+json (code
 * {@value #CODE}) for every cause: malformed id, unknown, suspended or closed school, missing or
 * inactive membership, no known roles, platform admin. The response never carries an id, so it
 * cannot reveal whether a school exists (ADR-018, ADR-019).
 */
public final class SchoolAccessDeniedException extends ApiProblemException {

    public static final String CODE = "SCHOOL_ACCESS_DENIED";

    public SchoolAccessDeniedException() {
        super(403, "Forbidden", CODE, "You do not have access to this school.");
    }
}
