package com.acme.schoolplatform.shared.api;

import java.util.List;

/** 409 {@value #CODE}: a code is already used in the school, with a field error for it (ADR-027). */
public final class DuplicateCodeException extends ApiProblemException {

    public static final String CODE = "DUPLICATE_CODE";

    public DuplicateCodeException(String field) {
        super(409, "Conflict", CODE, "This code is already used in the school.",
                List.of(new FieldError(field, "is already used in this school")));
    }
}
