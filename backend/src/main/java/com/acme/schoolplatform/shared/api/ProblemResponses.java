package com.acme.schoolplatform.shared.api;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import jakarta.ws.rs.core.Response;

/** Builds problem+json responses; the body is serialised here so the media type never depends on writer selection. */
public final class ProblemResponses {

    private ProblemResponses() {
    }

    public static Response of(ObjectMapper objectMapper, Problem problem) {
        String body;
        try {
            body = objectMapper.writeValueAsString(problem);
        } catch (JsonProcessingException e) {
            throw new IllegalStateException("Problem serialisation failed", e);
        }
        return Response.status(problem.status()).type(Problem.MEDIA_TYPE).entity(body).build();
    }

    public static Response of(ObjectMapper objectMapper, ApiProblemException exception) {
        return of(objectMapper, exception.toProblem());
    }
}
