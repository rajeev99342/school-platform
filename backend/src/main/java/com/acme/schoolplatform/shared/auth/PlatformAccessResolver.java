package com.acme.schoolplatform.shared.auth;

import java.util.Optional;

/**
 * Resolves whether a user is a platform admin (app-owned {@code platform_admins} registry, Q-ID-4;
 * IdP roles are never used). Implemented by the identity module; reads the database on every call
 * in its own new transaction. Returns empty for non-admins and for null, blank or non-canonical ids.
 */
public interface PlatformAccessResolver {

    Optional<PlatformAccess> resolve(String userId);
}
