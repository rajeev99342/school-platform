package com.acme.schoolplatform.shared.api;

/**
 * 415 {@value #CODE}: the request Content-Type is not accepted by the operation (for a merge-patch
 * operation, anything other than application/merge-patch+json). The body is not processed.
 */
public final class UnsupportedMediaTypeException extends ApiProblemException {

    public static final String CODE = "UNSUPPORTED_MEDIA_TYPE";

    public UnsupportedMediaTypeException() {
        super(415, "Unsupported Media Type", CODE, "The request Content-Type is not supported by this operation.");
    }
}
