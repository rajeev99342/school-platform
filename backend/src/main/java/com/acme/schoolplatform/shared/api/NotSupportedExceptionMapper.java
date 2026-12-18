package com.acme.schoolplatform.shared.api;

import com.fasterxml.jackson.databind.ObjectMapper;
import jakarta.ws.rs.NotSupportedException;
import jakarta.ws.rs.core.Response;
import jakarta.ws.rs.ext.ExceptionMapper;
import jakarta.ws.rs.ext.Provider;

/**
 * Quarkus REST answers a Content-Type that no {@code @Consumes} accepts with a bare 415; this mapper
 * replaces it with the contract's 415 {@code UNSUPPORTED_MEDIA_TYPE} problem body.
 */
@Provider
public class NotSupportedExceptionMapper implements ExceptionMapper<NotSupportedException> {

    private final ObjectMapper objectMapper;

    public NotSupportedExceptionMapper(ObjectMapper objectMapper) {
        this.objectMapper = objectMapper;
    }

    @Override
    public Response toResponse(NotSupportedException exception) {
        return ProblemResponses.of(objectMapper, new UnsupportedMediaTypeException());
    }
}
