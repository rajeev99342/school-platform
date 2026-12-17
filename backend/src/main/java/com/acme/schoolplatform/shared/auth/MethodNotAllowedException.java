package com.acme.schoolplatform.shared.auth;

import com.acme.schoolplatform.shared.api.ApiProblemException;

/** 405 problem+json with code {@value #CODE}. No Allow header is sent, so the API surface is not listed. */
public final class MethodNotAllowedException extends ApiProblemException {

    public static final String CODE = "METHOD_NOT_ALLOWED";

    public MethodNotAllowedException() {
        super(405, "Method Not Allowed", CODE, "This method is not allowed.");
    }
}
