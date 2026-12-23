package com.acme.schoolplatform.shared.api;

/** 409 {@value #CODE}: the {@code version} sent is stale, or a concurrent write won (ADR-027). */
public final class VersionConflictException extends ApiProblemException {

    public static final String CODE = "VERSION_CONFLICT";

    public VersionConflictException() {
        super(409, "Conflict", CODE, "The resource was changed by someone else. Reload it and try again.");
    }
}
