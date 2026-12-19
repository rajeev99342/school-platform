package com.acme.schoolplatform.schoolconfig.domain;

/** A campus postal address (ADR-027). Every field is optional; {@code state} is an {@link IndianState} code. */
public record PostalAddress(String line1, String line2, String city, String district, String state,
        String pinCode, String mapUrl) {

    public static final PostalAddress EMPTY = new PostalAddress(null, null, null, null, null, null, null);
}
