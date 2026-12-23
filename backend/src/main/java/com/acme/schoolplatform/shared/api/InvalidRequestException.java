package com.acme.schoolplatform.shared.api;

/** 400 {@value #CODE}: the body is not well-formed JSON or not a JSON object (ADR-027). Never echoes the body. */
public final class InvalidRequestException extends ApiProblemException {

    public static final String CODE = "INVALID_REQUEST";

    public InvalidRequestException() {
        super(400, "Bad Request", CODE, "The request body must be a well-formed JSON object.");
    }
}
