package com.acme.schoolplatform.shared.api;

/**
 * Base class for business errors that map to an {@code application/problem+json} response with a
 * stable machine-readable {@code code}. Messages must never contain personal data or identifiers.
 */
public abstract class ApiProblemException extends RuntimeException {

    private final int status;
    private final String title;
    private final String code;

    protected ApiProblemException(int status, String title, String code, String detail) {
        super(detail, null, false, false);
        this.status = status;
        this.title = title;
        this.code = code;
    }

    public int status() {
        return status;
    }

    public String title() {
        return title;
    }

    public String code() {
        return code;
    }

    public String detail() {
        return getMessage();
    }
}
