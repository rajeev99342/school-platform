package com.acme.schoolplatform.shared.api;

import java.util.List;

/** 409 with a {@code <THING>_STATE_CONFLICT} code: a state rule forbids the change (ADR-027). */
public final class StateConflictException extends ApiProblemException {

    public StateConflictException(String code, String detail) {
        super(409, "Conflict", code, detail);
    }

    /** As above, naming the offending fields (for example the dates of an overlapping academic year). */
    public StateConflictException(String code, String detail, List<FieldError> fieldErrors) {
        super(409, "Conflict", code, detail, fieldErrors);
    }
}
