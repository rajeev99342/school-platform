package com.acme.schoolplatform.shared.auth;

import com.acme.schoolplatform.shared.api.ApiProblemException;

/**
 * The caller is authenticated but lacks the permission for this operation: 403 problem+json with
 * code {@value #CODE}. The detail never names the permission, the caller or the target.
 */
public final class PermissionDeniedException extends ApiProblemException {

    public static final String CODE = "PERMISSION_DENIED";

    public PermissionDeniedException() {
        super(403, "Forbidden", CODE, "You do not have permission to perform this operation.");
    }
}
