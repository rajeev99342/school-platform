package com.acme.schoolplatform.shared.api;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.exc.MismatchedInputException;
import jakarta.ws.rs.core.Response;
import jakarta.ws.rs.ext.ExceptionMapper;
import jakarta.ws.rs.ext.Provider;

/**
 * Quarkus REST ships its own mapper for {@link MismatchedInputException} (a plain-text 400); this
 * more specific application mapper replaces it with the contract's 400 {@code INVALID_REQUEST}.
 */
@Provider
public class MismatchedInputExceptionMapper implements ExceptionMapper<MismatchedInputException> {

    private final ObjectMapper objectMapper;

    public MismatchedInputExceptionMapper(ObjectMapper objectMapper) {
        this.objectMapper = objectMapper;
    }

    @Override
    public Response toResponse(MismatchedInputException exception) {
        return ProblemResponses.of(objectMapper, new InvalidRequestException());
    }
}
