package com.acme.schoolplatform.shared.api;

import java.util.List;

/** 409 {@value #CODE}: a grade level displayOrder is already used in the school (ADR-030). */
public final class DuplicateDisplayOrderException extends ApiProblemException {

    public static final String CODE = "DUPLICATE_DISPLAY_ORDER";

    public DuplicateDisplayOrderException() {
        super(409, "Conflict", CODE, "This display order is already used in the school.",
                List.of(new FieldError("displayOrder", "is already used in this school")));
    }
}
