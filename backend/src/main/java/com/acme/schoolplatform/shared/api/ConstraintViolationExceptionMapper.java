package com.acme.schoolplatform.shared.api;

import com.fasterxml.jackson.databind.ObjectMapper;
import jakarta.validation.ConstraintViolation;
import jakarta.validation.ConstraintViolationException;
import jakarta.validation.Path;
import jakarta.ws.rs.core.Response;
import jakarta.ws.rs.ext.ExceptionMapper;
import jakarta.ws.rs.ext.Provider;
import java.util.Comparator;
import java.util.List;

/**
 * Bean Validation failures at the REST boundary become 400 {@code VALIDATION_FAILED} with one field
 * error per violation (ADR-027). The field is the property path without the method and parameter
 * prefix ({@code create.arg0.address.pinCode} becomes {@code address.pinCode}; a query parameter
 * keeps its own name). The rejected value is never echoed.
 */
@Provider
public class ConstraintViolationExceptionMapper implements ExceptionMapper<ConstraintViolationException> {

    private final ObjectMapper objectMapper;

    public ConstraintViolationExceptionMapper(ObjectMapper objectMapper) {
        this.objectMapper = objectMapper;
    }

    @Override
    public Response toResponse(ConstraintViolationException exception) {
        if (isReturnValueViolation(exception)) {
            // The server produced an invalid response: a bug, never the client's fault.
            return ProblemResponses.of(objectMapper,
                    new Problem(ApiProblemExceptionMapper.TYPE, "Internal Server Error", 500, null, null, null, null));
        }
        List<FieldError> errors = exception.getConstraintViolations().stream()
                .map(v -> new FieldError(field(v), v.getMessage() == null ? "is invalid" : v.getMessage()))
                .sorted(Comparator.comparing(FieldError::field).thenComparing(FieldError::message))
                .toList();
        if (errors.isEmpty()) {
            errors = List.of(new FieldError("body", "is invalid"));
        }
        return ProblemResponses.of(objectMapper, new ValidationFailedException(errors));
    }

    private static boolean isReturnValueViolation(ConstraintViolationException exception) {
        for (ConstraintViolation<?> violation : exception.getConstraintViolations()) {
            for (Path.Node node : violation.getPropertyPath()) {
                if (node.getKind() == jakarta.validation.ElementKind.RETURN_VALUE) {
                    return true;
                }
            }
        }
        return false;
    }

    static String field(ConstraintViolation<?> violation) {
        StringBuilder field = new StringBuilder();
        for (Path.Node node : violation.getPropertyPath()) {
            switch (node.getKind()) {
                case METHOD, CONSTRUCTOR, RETURN_VALUE, CROSS_PARAMETER -> field.setLength(0);
                case PARAMETER -> {
                    field.setLength(0);
                    field.append(node.getName());
                }
                case PROPERTY, CONTAINER_ELEMENT, BEAN -> {
                    if (node.getName() == null) {
                        continue;
                    }
                    if (isParameterPlaceholder(field)) {
                        field.setLength(0);
                    }
                    if (!field.isEmpty()) {
                        field.append('.');
                    }
                    field.append(node.getName());
                }
            }
        }
        return field.isEmpty() ? "body" : field.toString();
    }

    /** {@code argN} is the name of a body parameter compiled without -parameters. */
    private static boolean isParameterPlaceholder(StringBuilder field) {
        return field.toString().matches("arg[0-9]+");
    }
}
