package com.acme.schoolplatform.identity.domain;

/** A token issuer or subject that cannot be an identity key. The message holds only a category. */
public final class InvalidOidcIdentityException extends IllegalArgumentException {

    public enum Reason {
        MISSING,
        NOT_A_STRING,
        EMPTY,
        TOO_LONG,
        ILLEGAL_CHARACTER
    }

    private final OidcIdentity.Part part;
    private final Reason reason;

    public InvalidOidcIdentityException(OidcIdentity.Part part, Reason reason) {
        super(part + ":" + reason);
        this.part = part;
        this.reason = reason;
    }

    public OidcIdentity.Part part() {
        return part;
    }

    public Reason reason() {
        return reason;
    }
}
