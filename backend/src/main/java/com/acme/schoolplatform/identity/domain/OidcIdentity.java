package com.acme.schoolplatform.identity.domain;

/**
 * The only identity key of a user (ADR-011): the token issuer and subject, compared exactly.
 *
 * <p>Both values must be 1..255 characters of printable ASCII (0x21-0x7E) and are never trimmed
 * or normalised. The database column collation (ascii_bin) is PAD SPACE, so a value with trailing
 * whitespace would otherwise compare equal to a different stored subject; rejecting every
 * non-printable or space character here closes that gap.
 *
 * <p>Validation failures never include the rejected value: subjects are personal identifiers.
 */
public record OidcIdentity(String issuer, String subject) {

    public static final int MAX_LENGTH = 255;

    public OidcIdentity {
        check(Part.ISSUER, issuer);
        check(Part.SUBJECT, subject);
    }

    public static OidcIdentity of(String issuer, String subject) {
        return new OidcIdentity(issuer, subject);
    }

    private static void check(Part part, String value) {
        if (value == null) {
            throw new InvalidOidcIdentityException(part, InvalidOidcIdentityException.Reason.MISSING);
        }
        if (value.isEmpty()) {
            throw new InvalidOidcIdentityException(part, InvalidOidcIdentityException.Reason.EMPTY);
        }
        if (value.length() > MAX_LENGTH) {
            throw new InvalidOidcIdentityException(part, InvalidOidcIdentityException.Reason.TOO_LONG);
        }
        for (int i = 0; i < value.length(); i++) {
            char c = value.charAt(i);
            if (c < 0x21 || c > 0x7E) {
                throw new InvalidOidcIdentityException(part, InvalidOidcIdentityException.Reason.ILLEGAL_CHARACTER);
            }
        }
    }

    /** Never print the subject. */
    @Override
    public String toString() {
        return "OidcIdentity[redacted]";
    }

    public enum Part {
        ISSUER,
        SUBJECT
    }
}
