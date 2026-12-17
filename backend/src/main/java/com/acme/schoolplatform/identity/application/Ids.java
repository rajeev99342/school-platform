package com.acme.schoolplatform.identity.application;

import java.util.Optional;
import java.util.regex.Pattern;

/** Strict id parsing for values that may come from request headers. */
final class Ids {

    /**
     * Largest id the API accepts: 2^53 - 1, the largest integer a JavaScript number (Flutter web)
     * holds exactly (ADR-018). AUTO_INCREMENT ids stay far below it.
     */
    static final long MAX_ID = 9_007_199_254_740_991L;

    /** Plain decimal, no sign, no leading zero, no whitespace; at most 16 digits (MAX_ID has 16). */
    private static final Pattern CANONICAL = Pattern.compile("[1-9][0-9]{0,15}");

    private Ids() {
    }

    /**
     * Only the canonical decimal form of an id in 1..{@link #MAX_ID}. {@link Long#parseLong} alone
     * also accepts signs and leading zeros, which are rejected here so one id has one spelling.
     */
    static Optional<Long> canonicalId(String value) {
        if (value == null || !CANONICAL.matcher(value).matches()) {
            return Optional.empty();
        }
        long id = Long.parseLong(value);
        return id <= MAX_ID ? Optional.of(id) : Optional.empty();
    }
}
