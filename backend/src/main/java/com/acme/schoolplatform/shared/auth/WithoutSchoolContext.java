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
 * <p>Only for user-level endpoints ({@code /me}) and platform endpoints; platform endpoints must
 * also call {@code PlatformAccess.require}. The annotation is read from the matched method itself
 * only (never from the class, an interface or a superclass), so it cannot be applied to a class.
 * Every production use is pinned by the golden allowlist in {@code SchoolContextExemptionsTest}:
 * adding one needs a reviewed change to that list. {@link CurrentSchool} is unusable (500) on an
 * opted-out method.
 */
@Documented
@Retention(RetentionPolicy.RUNTIME)
@Target(ElementType.METHOD)
public @interface WithoutSchoolContext {
}
