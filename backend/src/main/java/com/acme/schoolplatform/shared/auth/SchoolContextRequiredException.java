package com.acme.schoolplatform.shared.auth;

import com.acme.schoolplatform.shared.api.ApiProblemException;

/**
 * The request has no usable school context selector: {@code X-School-Id} is absent, empty or
 * repeated. 400 problem+json with code {@value #CODE}; the detail never echoes the header.
 */
public final class SchoolContextRequiredException extends ApiProblemException {

    public static final String CODE = "SCHOOL_CONTEXT_REQUIRED";

    public SchoolContextRequiredException() {
        super(400, "Bad Request", CODE, "Send exactly one X-School-Id header.");
    }
}
