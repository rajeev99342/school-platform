package com.acme.schoolplatform.shared.api;

import com.fasterxml.jackson.annotation.JsonInclude;

/** RFC 9457 problem details, matching the contract's {@code Problem} schema field names. */
@JsonInclude(JsonInclude.Include.NON_NULL)
public record Problem(String type, String title, int status, String detail, String instance, String code,
        String traceId) {

    public static final String MEDIA_TYPE = "application/problem+json";
}
