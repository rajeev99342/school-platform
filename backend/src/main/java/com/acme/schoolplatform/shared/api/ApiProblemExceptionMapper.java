package com.acme.schoolplatform.shared.api;

import com.fasterxml.jackson.core.JsonProcessingException;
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
        Problem problem = new Problem(TYPE, exception.title(), exception.status(), exception.detail(), null,
                exception.code(), null);
        String body;
        try {
            // Serialised here so the problem+json media type never depends on writer selection.
            body = objectMapper.writeValueAsString(problem);
        } catch (JsonProcessingException e) {
            throw new IllegalStateException("Problem serialisation failed", e);
        }
        return Response.status(exception.status()).type(Problem.MEDIA_TYPE).entity(body).build();
    }
}
