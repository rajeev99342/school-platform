package com.acme.schoolplatform.shared.api;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertThrows;

import com.acme.schoolplatform.shared.auth.PermissionDeniedException;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.exc.MismatchedInputException;
import jakarta.validation.ConstraintViolationException;
import jakarta.validation.Validation;
import jakarta.validation.Validator;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.NotNull;
import jakarta.ws.rs.core.Response;
import java.util.List;
import org.hibernate.validator.messageinterpolation.ParameterMessageInterpolator;
import org.junit.jupiter.api.Test;

/** ADR-027 shared error mapping: Problem.fieldErrors and the validation / JSON mappers. */
class ProblemMappingTest {

    private static final ObjectMapper JSON = new ObjectMapper();

    @Test
    void existingProblemsHaveNoFieldErrorsProperty() throws Exception {
        Response response = new ApiProblemExceptionMapper(JSON).toResponse(new PermissionDeniedException());
        assertEquals(403, response.getStatus());
        assertEquals("application/problem+json", response.getMediaType().toString());
        String body = (String) response.getEntity();
        assertEquals("{\"type\":\"about:blank\",\"title\":\"Forbidden\",\"status\":403,"
                + "\"detail\":\"You do not have permission to perform this operation.\",\"code\":\"PERMISSION_DENIED\"}",
                body);
    }

    @Test
    void validationFailedCarriesFieldErrors() throws Exception {
        Response response = new ApiProblemExceptionMapper(JSON).toResponse(
                new ValidationFailedException(List.of(new FieldError("address.pinCode", "must be a six-digit PIN code"))));
        assertEquals(400, response.getStatus());
        var body = JSON.readTree((String) response.getEntity());
        assertEquals("VALIDATION_FAILED", body.get("code").asText());
        assertEquals("address.pinCode", body.get("fieldErrors").get(0).get("field").asText());
        assertEquals("must be a six-digit PIN code", body.get("fieldErrors").get(0).get("message").asText());
    }

    @Test
    void validationFailedNeedsAFieldError() {
        assertThrows(IllegalArgumentException.class, () -> new ValidationFailedException(List.of()));
    }

    @Test
    void duplicateCodeNamesTheField() {
        Problem problem = new DuplicateCodeException("code").toProblem();
        assertEquals(409, problem.status());
        assertEquals("code", problem.fieldErrors().get(0).field());
    }

    record Body(@NotNull String name, @Max(100) int size) {
    }

    @Test
    void beanValidationViolationsBecomeFieldErrorsWithoutValues() throws Exception {
        Validator validator = Validation.byDefaultProvider().configure()
                .messageInterpolator(new ParameterMessageInterpolator()).buildValidatorFactory().getValidator();
        var violations = validator.validate(new Body(null, 1000));
        Response response = new ConstraintViolationExceptionMapper(JSON)
                .toResponse(new ConstraintViolationException(violations));
        assertEquals(400, response.getStatus());
        var body = JSON.readTree((String) response.getEntity());
        assertEquals("VALIDATION_FAILED", body.get("code").asText());
        assertEquals("name", body.get("fieldErrors").get(0).get("field").asText());
        assertEquals("size", body.get("fieldErrors").get(1).get("field").asText());
        assertFalse(body.toString().contains("1000"));
    }

    @Test
    void mismatchedJsonInputIsInvalidRequest() throws Exception {
        Response response = new MismatchedInputExceptionMapper(JSON)
                .toResponse(MismatchedInputException.from(null, Body.class, "secret value"));
        assertEquals(400, response.getStatus());
        var body = JSON.readTree((String) response.getEntity());
        assertEquals("INVALID_REQUEST", body.get("code").asText());
        assertFalse(body.toString().contains("secret"));
    }

    @Test
    void jsonBodiesAcceptOnlyOneObject() {
        JsonBodies bodies = new JsonBodies(JSON);
        assertEquals("{\"a\":1}", bodies.readObject("{\"a\":1}".getBytes()).toString());
        for (String bad : List.of("", "null", "[]", "1", "{\"a\":1} {}", "{\"a\":")) {
            assertThrows(InvalidRequestException.class, () -> bodies.readObject(bad.getBytes()), bad);
        }
        assertThrows(InvalidRequestException.class, () -> bodies.readObject(null));
    }
}
