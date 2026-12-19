package com.acme.schoolplatform.schoolconfig.application;

import com.acme.schoolplatform.auditprivacy.application.AuditFields;
import com.acme.schoolplatform.shared.validation.FieldErrors;
import java.util.Optional;
import java.util.Set;
import java.util.regex.Pattern;

/**
 * Rules for the permanent school code (ADR-029). The value is checked exactly as sent: never
 * trimmed and never changed in case. One field error for {@code code}; it never echoes the value.
 * Uniqueness (case-insensitive, through uq_schools_code) is checked by {@link FinalizeSchoolCode}.
 */
final class SchoolCodeRules {

    static final String FIELD = "code";
    static final String SCHOOL_CODE_STATE_CONFLICT = "SCHOOL_CODE_STATE_CONFLICT";

    /** 4 to 20 characters: upper-case letters, digits and '-', starting and ending with a letter or digit. */
    static final Pattern FORMAT = Pattern.compile("^[A-Z0-9][A-Z0-9-]{2,18}[A-Z0-9]$");
    private static final Pattern LETTER = Pattern.compile("[A-Z]");

    static final Set<String> RESERVED = Set.of("ADMIN", "PLATFORM", "SYSTEM", "SUPPORT", "ROOT", "API", "TEST",
            "DEMO", "NULL", "NONE");

    /**
     * School codes are not personal data, so they are audited with values. {@code code} is written
     * to before/after only when it changed; {@link FinalizeSchoolCode} always adds the final code and
     * {@code codeFinalizedAt} to {@code after_json}.
     */
    static final AuditFields AUDIT_FIELDS = new AuditFields(Set.of("code"), Set.of());

    private SchoolCodeRules() {
    }

    /** The code when it is valid; otherwise empty, with one field error for {@code code}. */
    static Optional<String> validate(FieldErrors errors, String code) {
        String problem = problem(code);
        if (problem != null) {
            errors.add(FIELD, problem);
            return Optional.empty();
        }
        return Optional.of(code);
    }

    private static String problem(String code) {
        if (!FORMAT.matcher(code).matches()) {
            return "must be 4 to 20 characters: upper-case letters A-Z, digits 0-9 and '-', starting and ending"
                    + " with a letter or digit";
        }
        if (code.contains("--")) {
            return "must not contain '--'";
        }
        if (!LETTER.matcher(code).find()) {
            return "must contain at least one letter";
        }
        if (code.startsWith(TemporarySchoolCodes.PREFIX)) {
            return "must not start with " + TemporarySchoolCodes.PREFIX + ", which marks a temporary code";
        }
        if (RESERVED.contains(code)) {
            return "is a reserved word";
        }
        return null;
    }
}
