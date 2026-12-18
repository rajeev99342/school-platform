package com.acme.schoolplatform.shared.api;

import java.util.List;

/** 400 {@value #CODE}: one or more request fields are invalid; {@code fieldErrors} names each (ADR-027). */
public final class ValidationFailedException extends ApiProblemException {

    public static final String CODE = "VALIDATION_FAILED";

    public ValidationFailedException(List<FieldError> fieldErrors) {
        super(400, "Bad Request", CODE, "One or more fields are invalid.", requireNotEmpty(fieldErrors));
    }

    private static List<FieldError> requireNotEmpty(List<FieldError> fieldErrors) {
        if (fieldErrors == null || fieldErrors.isEmpty()) {
            throw new IllegalArgumentException("VALIDATION_FAILED needs at least one field error");
        }
        return fieldErrors;
    }
}
