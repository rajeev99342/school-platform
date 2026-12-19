package com.acme.schoolplatform.shared.api;

import com.fasterxml.jackson.databind.ObjectMapper;
import jakarta.ws.rs.core.Response;
import jakarta.ws.rs.ext.ExceptionMapper;
import jakarta.ws.rs.ext.Provider;

/** Maps {@link ApiProblemException} (also when thrown from request filters) to problem+json. */
@Provider
public class ApiProblemExceptionMapper implements ExceptionMapper<ApiProblemException> {

    public static final String TYPE = "about:blank";

    private final ObjectMapper objectMapper;

    public ApiProblemExceptionMapper(ObjectMapper objectMapper) {
        this.objectMapper = objectMapper;
    }

    @Override
    public Response toResponse(ApiProblemException exception) {
        return ProblemResponses.of(objectMapper, exception);
    }
}
