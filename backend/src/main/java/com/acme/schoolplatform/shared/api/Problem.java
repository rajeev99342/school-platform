package com.acme.schoolplatform.shared.api;

import com.fasterxml.jackson.annotation.JsonInclude;
import java.util.List;

/**
 * RFC 9457 problem details, matching the contract's {@code Problem} schema field names.
 * {@code fieldErrors} is present only with VALIDATION_FAILED and DUPLICATE_CODE (ADR-027).
 */
@JsonInclude(JsonInclude.Include.NON_NULL)
public record Problem(String type, String title, int status, String detail, String instance, String code,
        String traceId, List<FieldError> fieldErrors) {

    public static final String MEDIA_TYPE = "application/problem+json";

    public Problem {
        fieldErrors = fieldErrors == null || fieldErrors.isEmpty() ? null : List.copyOf(fieldErrors);
    }

    /** A problem without field errors. */
    public Problem(String type, String title, int status, String detail, String instance, String code,
            String traceId) {
        this(type, title, status, detail, instance, code, traceId, null);
    }
}
