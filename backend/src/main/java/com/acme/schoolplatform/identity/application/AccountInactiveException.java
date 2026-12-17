package com.acme.schoolplatform.identity.application;

import com.acme.schoolplatform.shared.api.ApiProblemException;

/**
 * The authenticated user is LOCKED or DISABLED. Both map to the same 403 code, so the response
 * does not reveal which.
 */
public final class AccountInactiveException extends ApiProblemException {

    public static final String CODE = "ACCOUNT_INACTIVE";

    public AccountInactiveException() {
        super(403, "Forbidden", CODE, "The account is not active.");
    }
}
