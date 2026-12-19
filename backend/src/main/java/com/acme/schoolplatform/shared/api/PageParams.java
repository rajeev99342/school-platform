package com.acme.schoolplatform.shared.api;

import com.acme.schoolplatform.shared.validation.FieldErrors;

/**
 * Contract {@code page} (&ge; 0, default 0) and {@code size} (1..100, default 20) query parameters.
 * Parsed by hand from strings so a non-numeric value is a 400 VALIDATION_FAILED, not a JAX-RS 404.
 */
public record PageParams(int page, int size) {

    public static final int DEFAULT_SIZE = 20;
    public static final int MAX_SIZE = 100;

    public static PageParams parse(String page, String size, FieldErrors errors) {
        int p = parse(page, "page", 0, 0, Integer.MAX_VALUE / MAX_SIZE, errors);
        int s = parse(size, "size", DEFAULT_SIZE, 1, MAX_SIZE, errors);
        return new PageParams(p, s);
    }

    private static int parse(String raw, String field, int defaultValue, int min, int max, FieldErrors errors) {
        if (raw == null) {
            return defaultValue;
        }
        if (!raw.matches("[0-9]{1,9}")) {
            errors.add(field, "must be an integer between " + min + " and " + max);
            return defaultValue;
        }
        int value = Integer.parseInt(raw);
        if (value < min || value > max) {
            errors.add(field, "must be an integer between " + min + " and " + max);
            return defaultValue;
        }
        return value;
    }
}
