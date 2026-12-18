package com.acme.schoolplatform.schoolconfig.application;

import com.acme.schoolplatform.shared.validation.FieldErrors;
import com.acme.schoolplatform.shared.validation.TextRules;
import java.net.URI;
import java.net.URISyntaxException;
import java.time.ZoneId;
import java.util.Optional;
import java.util.Set;
import java.util.regex.Pattern;

/**
 * Field rules for the school profile and campuses (ADR-027), checked in the application so a user
 * never sees a database CHECK error. Each method adds a field error (never echoing the value) and
 * returns the accepted value, or empty when the value is invalid.
 */
final class SchoolConfigRules {

    static final Pattern CAMPUS_CODE = Pattern.compile("^[A-Z0-9][A-Z0-9-]{1,19}$");
    static final Pattern UDISE = Pattern.compile("^[0-9]{11}$");
    static final Pattern PIN_CODE = Pattern.compile("^[1-9][0-9]{5}$");
    static final Pattern E164 = Pattern.compile("^[+][1-9][0-9]{7,14}$");
    static final Pattern EMAIL = Pattern.compile("^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$");
    static final Pattern HTTP_URL = Pattern.compile("^https?://[^\\s]+$");
    static final Pattern HTTPS_URL = Pattern.compile("^https://[^\\s]+$");
    /** Offset-style ids that ZoneId lists (Etc/GMT+5, GMT0 aside) are refused: only region ids. */
    static final Pattern OFFSET_STYLE = Pattern.compile(".*[+-][0-9].*");
    /**
     * Region ids only: "Area/Location". Refuses POSIX-rule and legacy ids that ZoneId also lists
     * (EST5EDT, GMT0, SystemV/EST5, Etc/GMT0); UTC and Etc/UTC are the only exceptions (V1-01).
     */
    static final Pattern REGION_STYLE = Pattern.compile("^(?!SystemV/)(?!Etc/)[A-Za-z_]+/[A-Za-z0-9_/-]+$");
    private static final Set<String> UTC_IDS = Set.of("UTC", "Etc/UTC");

    static final int MIN_ESTABLISHED_YEAR = 1800;

    private static final Set<String> ZONE_IDS = ZoneId.getAvailableZoneIds();

    private SchoolConfigRules() {
    }

    static Optional<String> matches(FieldErrors errors, String field, String value, Pattern pattern,
            String message) {
        if (!pattern.matcher(value).matches()) {
            errors.add(field, message);
            return Optional.empty();
        }
        return Optional.of(value);
    }

    /** An exact IANA region id from {@link ZoneId#getAvailableZoneIds()}; offsets and case variants are refused. */
    static Optional<String> timezone(FieldErrors errors, String field, String value) {
        boolean regionId = UTC_IDS.contains(value) || REGION_STYLE.matcher(value).matches();
        if (value.length() > 64 || !ZONE_IDS.contains(value) || OFFSET_STYLE.matcher(value).matches()
                || !regionId) {
            errors.add(field, "must be an IANA time zone region id, for example Asia/Kolkata");
            return Optional.empty();
        }
        return Optional.of(value);
    }

    static Optional<String> email(FieldErrors errors, String field, String value) {
        if (TextRules.length(value) > 254 || TextRules.hasControlCharacters(value)
                || !EMAIL.matcher(value).matches()) {
            errors.add(field, "must be an email address");
            return Optional.empty();
        }
        return Optional.of(value);
    }

    /** An absolute URL with the allowed scheme(s), printable ASCII only (ascii_bin column), at most {@code max}. */
    static Optional<String> url(FieldErrors errors, String field, String value, boolean httpsOnly, int max) {
        String message = httpsOnly ? "must be an https URL" : "must be an http or https URL";
        if (value.length() > max) {
            errors.add(field, "must be at most " + max + " characters");
            return Optional.empty();
        }
        if (!TextRules.isPrintableAscii(value) || !(httpsOnly ? HTTPS_URL : HTTP_URL).matcher(value).matches()) {
            errors.add(field, message);
            return Optional.empty();
        }
        try {
            URI uri = new URI(value);
            if (uri.getHost() == null || uri.getHost().isEmpty()) {
                errors.add(field, message);
                return Optional.empty();
            }
        } catch (URISyntaxException e) {
            errors.add(field, message);
            return Optional.empty();
        }
        return Optional.of(value);
    }

    /** Printable ASCII text (ascii_bin column), not blank, at most {@code max}. */
    static Optional<String> asciiText(FieldErrors errors, String field, String value, int max) {
        if (!TextRules.freeText(errors, field, value, max)) {
            return Optional.empty();
        }
        if (!TextRules.isPrintableAscii(value)) {
            errors.add(field, "must contain only printable ASCII characters");
            return Optional.empty();
        }
        return Optional.of(value);
    }

    static Optional<String> freeText(FieldErrors errors, String field, String value, int max) {
        return TextRules.freeText(errors, field, value, max) ? Optional.of(value) : Optional.empty();
    }

    static Optional<String> name(FieldErrors errors, String field, String value, int min, int max) {
        return TextRules.name(errors, field, value, min, max) ? Optional.of(value) : Optional.empty();
    }

    static <E extends Enum<E>> Optional<E> enumValue(FieldErrors errors, String field, String value, Class<E> type) {
        for (E constant : type.getEnumConstants()) {
            if (constant.name().equals(value)) {
                return Optional.of(constant);
            }
        }
        errors.add(field, "must be one of " + java.util.Arrays.toString(type.getEnumConstants()));
        return Optional.empty();
    }
}
