package com.acme.schoolplatform.shared.api;

import java.util.List;

/**
 * Base class for business errors that map to an {@code application/problem+json} response with a
 * stable machine-readable {@code code}. Messages must never contain personal data or identifiers.
 */
public abstract class ApiProblemException extends RuntimeException {

    private final int status;
    private final String title;
    private final String code;
    private final List<FieldError> fieldErrors;

    protected ApiProblemException(int status, String title, String code, String detail) {
        this(status, title, code, detail, List.of());
    }

    protected ApiProblemException(int status, String title, String code, String detail,
            List<FieldError> fieldErrors) {
        super(detail, null, false, false);
        this.status = status;
        this.title = title;
        this.code = code;
        this.fieldErrors = List.copyOf(fieldErrors);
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

    /** Never null; empty when the problem has no field errors. */
    public List<FieldError> fieldErrors() {
        return fieldErrors;
    }

    /** The problem body for this exception. */
    public Problem toProblem() {
        return new Problem(ApiProblemExceptionMapper.TYPE, title, status, getMessage(), null, code, null,
                fieldErrors);
    }
}
