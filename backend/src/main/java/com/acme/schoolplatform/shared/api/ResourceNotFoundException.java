package com.acme.schoolplatform.shared.api;

/**
 * 404 {@value #CODE}. One fixed body for a missing id and another school's id, so the response
 * never reveals that a row exists elsewhere (ADR-027).
 */
public final class ResourceNotFoundException extends ApiProblemException {

    public static final String CODE = "NOT_FOUND";

    public ResourceNotFoundException() {
        super(404, "Not Found", CODE, "The resource was not found.");
    }
}
