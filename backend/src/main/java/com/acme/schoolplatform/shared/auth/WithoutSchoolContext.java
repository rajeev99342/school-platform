package com.acme.schoolplatform.shared.auth;

import java.lang.annotation.Documented;
import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;

/**
 * Opts one JAX-RS resource method under /api out of the school context (ADR-019). Without it,
 * {@link SchoolContextRequestFilter} requires a valid {@code X-School-Id} for every /api method.
 *
 * <p>Only for platform endpoints (ADR-028) and user-level endpoints ({@code /me}). A platform
 * endpoint must call {@link CurrentPlatformAdmin#require(PlatformPermission)}: at runtime,
 * {@link PlatformAccessGuardResponseFilter} replaces any 2xx answer of an opted-out method with a
 * 500 problem when no platform permission was granted during the request, so a forgotten check
 * fails closed (an existing 4xx answer is never changed). A user-level endpoint sets
 * {@link #userLevel()} and is exempt from that guard.
 *
 * <p>The annotation is read from the matched method itself only (never from the class, an
 * interface or a superclass), so it cannot be applied to a class. Every production use, including
 * its {@link #userLevel()} value, is pinned by the golden allowlist in
 * {@code SchoolContextExemptionsTest}: adding one needs a reviewed change to that list.
 * {@link CurrentSchool} is unusable (500) on an opted-out method.
 */
@Documented
@Retention(RetentionPolicy.RUNTIME)
@Target(ElementType.METHOD)
public @interface WithoutSchoolContext {

    /**
     * True for a user-level endpoint ({@code GET /me}, ADR-020) that needs no platform permission;
     * the only production use is pinned by the golden allowlist. False (the default) means a
     * platform endpoint, which must be granted by {@link CurrentPlatformAdmin}.
     */
    boolean userLevel() default false;
}
