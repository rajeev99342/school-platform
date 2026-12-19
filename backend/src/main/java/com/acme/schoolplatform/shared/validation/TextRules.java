package com.acme.schoolplatform.shared.validation;

/**
 * Text checks shared by configuration writes. Values are never trimmed (ADR-015, ADR-027): a value
 * that would need trimming is refused instead. Messages never echo the value.
 */
public final class TextRules {

    private TextRules() {
    }

    public static int length(String value) {
        return value.codePointCount(0, value.length());
    }

    public static boolean isWhitespaceOnly(String value) {
        return !value.isEmpty() && value.codePoints().allMatch(cp -> Character.isWhitespace(cp)
                || Character.isSpaceChar(cp));
    }

    public static boolean hasControlCharacters(String value) {
        return value.codePoints().anyMatch(Character::isISOControl);
    }

    public static boolean hasLeadingOrTrailingWhitespace(String value) {
        if (value.isEmpty()) {
            return false;
        }
        int first = value.codePointAt(0);
        int last = value.codePointBefore(value.length());
        return isSpace(first) || isSpace(last);
    }

    /** Printable ASCII (0x20..0x7E) only, for columns stored as ascii_bin. */
    public static boolean isPrintableAscii(String value) {
        return value.chars().allMatch(c -> c >= 0x20 && c <= 0x7E);
    }

    /**
     * Free text: not whitespace-only, no control characters, at most {@code max} characters. Adds
     * an error and returns false when a rule fails.
     */
    public static boolean freeText(FieldErrors errors, String field, String value, int max) {
        if (isWhitespaceOnly(value)) {
            errors.add(field, "must not be blank");
            return false;
        }
        if (hasControlCharacters(value)) {
            errors.add(field, "must not contain control characters");
            return false;
        }
        if (length(value) > max) {
            errors.add(field, "must be at most " + max + " characters");
            return false;
        }
        return true;
    }

    /** A display name: {@code min..max} characters, no leading or trailing whitespace, no control characters. */
    public static boolean name(FieldErrors errors, String field, String value, int min, int max) {
        if (!freeText(errors, field, value, max)) {
            return false;
        }
        if (hasLeadingOrTrailingWhitespace(value)) {
            errors.add(field, "must not start or end with whitespace");
            return false;
        }
        if (length(value) < min) {
            errors.add(field, "must be at least " + min + " characters");
            return false;
        }
        return true;
    }

    private static boolean isSpace(int cp) {
        return Character.isWhitespace(cp) || Character.isSpaceChar(cp);
    }
}
