package com.acme.schoolplatform.shared.api;

import com.acme.schoolplatform.shared.validation.FieldErrors;
import com.acme.schoolplatform.shared.validation.PatchField;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.node.ObjectNode;
import java.util.Optional;

/**
 * Reads typed fields from a JSON object request body into commands, collecting type errors as
 * field errors instead of throwing (ADR-027). Unknown properties are ignored because only named
 * properties are read. Error paths are dot-separated ({@code address.pinCode}). Never echoes values.
 *
 * <p>Two families of accessors:
 * <ul>
 * <li>{@code patch*} for {@code application/merge-patch+json}: absent, {@code ""} (clear) or a
 * value; an explicit JSON {@code null} is a field error, because this API never clears with null;</li>
 * <li>{@code optional*} / {@code required*} for create bodies: {@code null} means not sent.</li>
 * </ul>
 */
public final class JsonObjectReader {

    private final ObjectNode node;
    private final String prefix;
    private final FieldErrors errors;

    private JsonObjectReader(ObjectNode node, String prefix, FieldErrors errors) {
        this.node = node;
        this.prefix = prefix;
        this.errors = errors;
    }

    /** @throws InvalidRequestException when the body is missing or not a JSON object */
    public static JsonObjectReader of(JsonNode body, FieldErrors errors) {
        if (!(body instanceof ObjectNode object)) {
            throw new InvalidRequestException();
        }
        return new JsonObjectReader(object, "", errors);
    }

    public String path(String name) {
        return prefix + name;
    }

    public boolean has(String name) {
        return node.has(name);
    }

    /** Each listed property that is present (with any value, also null) is a field error. */
    public void rejectReadOnly(String... names) {
        for (String name : names) {
            if (node.has(name)) {
                errors.add(path(name), "is read-only");
            }
        }
    }

    // --- merge patch ----------------------------------------------------------------------------

    /** A text field: {@code ""} clears it. */
    public PatchField<String> patchText(String name) {
        JsonNode value = node.get(name);
        if (value == null) {
            return PatchField.absent();
        }
        if (value.isNull()) {
            return nullNotAllowed(name);
        }
        if (!value.isTextual()) {
            errors.add(path(name), "must be a string");
            return PatchField.absent();
        }
        return value.textValue().isEmpty() ? PatchField.clear() : PatchField.set(value.textValue());
    }

    public PatchField<Long> patchLong(String name) {
        JsonNode value = node.get(name);
        if (value == null) {
            return PatchField.absent();
        }
        if (value.isNull()) {
            return nullNotAllowed(name);
        }
        Optional<Long> parsed = asLong(name, value);
        return parsed.isPresent() ? PatchField.set(parsed.get()) : PatchField.absent();
    }

    public PatchField<Boolean> patchBoolean(String name) {
        JsonNode value = node.get(name);
        if (value == null) {
            return PatchField.absent();
        }
        if (value.isNull()) {
            return nullNotAllowed(name);
        }
        if (!value.isBoolean()) {
            errors.add(path(name), "must be true or false");
            return PatchField.absent();
        }
        return PatchField.set(value.booleanValue());
    }

    /** A nested merge-patch object; empty when absent, null or not an object (the last two are errors). */
    public Optional<JsonObjectReader> patchObject(String name) {
        JsonNode value = node.get(name);
        if (value == null) {
            return Optional.empty();
        }
        if (value.isNull()) {
            nullNotAllowed(name);
            return Optional.empty();
        }
        return nested(name, value);
    }

    /** The required {@code version} of a merge patch, or empty with a field error. */
    public Optional<Long> requiredLong(String name) {
        JsonNode value = node.get(name);
        if (value == null || value.isNull()) {
            errors.add(path(name), "is required");
            return Optional.empty();
        }
        return asLong(name, value);
    }

    // --- create bodies -----------------------------------------------------------------------------

    /** A text field of a create body; absent and null both mean not sent. */
    public Optional<String> optionalText(String name) {
        JsonNode value = node.get(name);
        if (value == null || value.isNull()) {
            return Optional.empty();
        }
        if (!value.isTextual()) {
            errors.add(path(name), "must be a string");
            return Optional.empty();
        }
        return Optional.of(value.textValue());
    }

    /** A required text field; empty (with a field error) when absent, null or not a string. */
    public Optional<String> requiredText(String name) {
        JsonNode value = node.get(name);
        if (value == null || value.isNull()) {
            errors.add(path(name), "is required");
            return Optional.empty();
        }
        return optionalText(name);
    }

    /** An integer field of a create body; absent and null both mean not sent. */
    public Optional<Long> optionalLong(String name) {
        JsonNode value = node.get(name);
        if (value == null || value.isNull()) {
            return Optional.empty();
        }
        return asLong(name, value);
    }

    public Optional<Boolean> optionalBoolean(String name) {
        JsonNode value = node.get(name);
        if (value == null || value.isNull()) {
            return Optional.empty();
        }
        if (!value.isBoolean()) {
            errors.add(path(name), "must be true or false");
            return Optional.empty();
        }
        return Optional.of(value.booleanValue());
    }

    /** A required nested object; empty (with a field error) when absent, null or not an object. */
    public Optional<JsonObjectReader> requiredObject(String name) {
        JsonNode value = node.get(name);
        if (value == null || value.isNull()) {
            errors.add(path(name), "is required");
            return Optional.empty();
        }
        return nested(name, value);
    }

    private Optional<JsonObjectReader> nested(String name, JsonNode value) {
        if (!(value instanceof ObjectNode object)) {
            errors.add(path(name), "must be an object");
            return Optional.empty();
        }
        return Optional.of(new JsonObjectReader(object, path(name) + ".", errors));
    }

    private Optional<Long> asLong(String name, JsonNode value) {
        if (!value.isIntegralNumber() || !value.canConvertToLong()) {
            errors.add(path(name), "must be an integer");
            return Optional.empty();
        }
        return Optional.of(value.longValue());
    }

    private <T> PatchField<T> nullNotAllowed(String name) {
        errors.add(path(name), "must not be null; send an empty string to clear an optional text field");
        return PatchField.absent();
    }
}
