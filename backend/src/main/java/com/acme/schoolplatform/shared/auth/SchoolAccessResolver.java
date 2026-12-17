package com.acme.schoolplatform.shared.auth;

import java.util.Optional;

/**
 * Resolves a user's access in one school. Implemented by the identity module, so {@code shared}
 * never depends on it.
 *
 * <p>Implementations read the database on every call in their own new transaction (no cross-request
 * cache) and return empty, never throw, when the ids are null, blank or not canonical positive
 * decimal ids (no sign, leading zero or whitespace; at most 2^53 - 1), when the school does not exist or is not ACTIVE, when the membership is missing or not
 * ACTIVE, when the membership has no known roles, or when the user is a platform admin (Q-ROLE-2).
 * These cases are indistinguishable to the caller, so a response cannot reveal whether a school
 * exists.
 */
public interface SchoolAccessResolver {

    Optional<SchoolAccess> resolve(String userId, String schoolId);
}
