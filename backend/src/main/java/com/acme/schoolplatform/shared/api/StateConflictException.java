package com.acme.schoolplatform.shared.api;

/** 409 with a {@code <THING>_STATE_CONFLICT} code: a state rule forbids the change (ADR-027). */
public final class StateConflictException extends ApiProblemException {

    public StateConflictException(String code, String detail) {
        super(409, "Conflict", code, detail);
    }
}
