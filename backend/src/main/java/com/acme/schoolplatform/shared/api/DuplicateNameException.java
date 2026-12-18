package com.acme.schoolplatform.shared.api;

import java.util.List;

/** 409 {@value #CODE}: a name is already used in its uniqueness scope, with a field error for it (ADR-030). */
public final class DuplicateNameException extends ApiProblemException {

    public static final String CODE = "DUPLICATE_NAME";

    public DuplicateNameException(String field) {
        super(409, "Conflict", CODE, "This name is already used.",
                List.of(new FieldError(field, "is already used")));
    }
}
