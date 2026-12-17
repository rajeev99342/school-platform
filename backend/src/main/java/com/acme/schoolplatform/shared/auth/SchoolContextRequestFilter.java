package com.acme.schoolplatform.shared.auth;

import io.micrometer.core.instrument.Counter;
import io.micrometer.core.instrument.MeterRegistry;
import io.quarkus.security.AuthenticationFailedException;
import io.quarkus.security.identity.SecurityIdentity;
import jakarta.annotation.Priority;
import jakarta.ws.rs.container.ContainerRequestContext;
import jakarta.ws.rs.container.ContainerRequestFilter;
import jakarta.ws.rs.container.ResourceInfo;
import jakarta.ws.rs.ext.Provider;
import java.lang.reflect.Method;
import java.util.List;
import java.util.Optional;
import org.jboss.logging.Logger;

/**
 * M1-04 / ADR-019: deny by default. Every JAX-RS resource method under /api runs in a school
 * context unless the matched method itself carries {@link WithoutSchoolContext}.
 *
 * <p>Post-matching and after {@link ActiveUserRequestFilter}, so an inactive account is rejected
 * (ACCOUNT_INACTIVE) before the header is looked at. Fails closed: an anonymous caller or a missing
 * resource method is rejected. The header is read as a list: absent, empty or repeated is 400
 * {@code SCHOOL_CONTEXT_REQUIRED}; the single raw value is handed to {@link SchoolAccessResolver}
 * unchanged (it alone parses ids), and any failure is one fixed 403 {@code SCHOOL_ACCESS_DENIED}.
 * The check reads the database in its own committed transaction before the use case runs, so a
 * suspension takes effect on the next request. Runs before the request body is deserialised.
 */
@Provider
@Priority(SchoolContextRequestFilter.PRIORITY)
public class SchoolContextRequestFilter implements ContainerRequestFilter {

    public static final int PRIORITY = ActiveUserRequestFilter.PRIORITY + 100;
    public static final String HEADER = "X-School-Id";
    public static final String DENIED_METRIC = "tenant.school_context.denied";

    private static final Logger LOG = Logger.getLogger(SchoolContextRequestFilter.class);

    private final ResourceInfo resourceInfo;
    private final SecurityIdentity securityIdentity;
    private final CurrentPrincipal currentPrincipal;
    private final CurrentSchool currentSchool;
    private final SchoolAccessResolver resolver;
    private final Counter denied;

    public SchoolContextRequestFilter(ResourceInfo resourceInfo, SecurityIdentity securityIdentity,
            CurrentPrincipal currentPrincipal, CurrentSchool currentSchool, SchoolAccessResolver resolver,
            MeterRegistry meterRegistry) {
        this.resourceInfo = resourceInfo;
        this.securityIdentity = securityIdentity;
        this.currentPrincipal = currentPrincipal;
        this.currentSchool = currentSchool;
        this.resolver = resolver;
        // No tags: /q/metrics is unauthenticated until Q-OPS-1, so nothing may identify a school or user.
        this.denied = Counter.builder(DENIED_METRIC)
                .description("Requests rejected for a missing, repeated or unauthorised X-School-Id")
                .register(meterRegistry);
    }

    @Override
    public void filter(ContainerRequestContext requestContext) {
        if (!ActiveUserRequestFilter.isApiPath(requestContext.getUriInfo().getPath())) {
            return;
        }
        if (securityIdentity.isAnonymous()) {
            // The HTTP policy already rejects anonymous /api requests; never let one through here.
            throw new AuthenticationFailedException();
        }
        Method method = resourceInfo.getResourceMethod();
        if (method == null) {
            throw deny();
        }
        if (method.isAnnotationPresent(WithoutSchoolContext.class)) {
            return;
        }
        List<String> values = requestContext.getHeaders().get(HEADER);
        if (values == null || values.isEmpty() || values.size() > 1 || values.get(0) == null
                || values.get(0).isEmpty()) {
            denied.increment();
            LOG.debug("School context required: X-School-Id absent, empty or repeated");
            throw new SchoolContextRequiredException();
        }
        ResolvedPrincipal principal = currentPrincipal.get();
        Optional<SchoolAccess> access = resolver.resolve(principal.userId().toString(), values.get(0));
        if (access.isEmpty()) {
            throw deny();
        }
        if (!access.get().userId().equals(principal.userId())) {
            throw new IllegalStateException("Resolved school access belongs to another user");
        }
        currentSchool.set(access.get());
    }

    private SchoolAccessDeniedException deny() {
        denied.increment();
        LOG.debug("School context denied");
        return new SchoolAccessDeniedException();
    }
}
