package com.acme.schoolplatform.shared.validation;

import com.acme.schoolplatform.shared.api.FieldError;
import com.acme.schoolplatform.shared.api.ValidationFailedException;
import java.util.ArrayList;
import java.util.Collection;
import java.util.List;

/** Collects field errors so that one 400 VALIDATION_FAILED names every invalid field. Not thread-safe. */
public final class FieldErrors {

    private final List<FieldError> errors = new ArrayList<>();

    public FieldErrors() {
    }

    public FieldErrors(Collection<FieldError> initial) {
        errors.addAll(initial);
    }

    public void add(String field, String message) {
        errors.add(new FieldError(field, message));
    }

    public boolean has(String field) {
        return errors.stream().anyMatch(e -> e.field().equals(field));
    }

    public boolean isEmpty() {
        return errors.isEmpty();
    }

    public List<FieldError> asList() {
        return List.copyOf(errors);
    }

    /** @throws ValidationFailedException when any error was collected */
    public void throwIfAny() {
        if (!errors.isEmpty()) {
            throw new ValidationFailedException(errors);
        }
    }
}
