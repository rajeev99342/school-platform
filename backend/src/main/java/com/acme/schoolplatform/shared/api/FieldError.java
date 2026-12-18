package com.acme.schoolplatform.shared.api;

import java.util.Objects;

/**
 * One invalid request field (contract {@code Problem.fieldErrors[]}). {@code field} is the JSON
 * property path in the request body, dot-separated for nested objects ({@code address.pinCode}).
 * {@code message} is English and not stable, and it must never echo the submitted value.
 */
public record FieldError(String field, String message) {

    public FieldError {
        Objects.requireNonNull(field, "field");
        Objects.requireNonNull(message, "message");
    }
}
