package com.acme.schoolplatform.shared.auth;

import com.acme.schoolplatform.shared.api.ApiProblemExceptionMapper;
import com.acme.schoolplatform.shared.api.Problem;
import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import jakarta.ws.rs.container.ContainerRequestContext;
import jakarta.ws.rs.container.ContainerResponseContext;
import jakarta.ws.rs.container.ContainerResponseFilter;
import jakarta.ws.rs.container.ResourceInfo;
import jakarta.ws.rs.core.HttpHeaders;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;
import jakarta.ws.rs.ext.Provider;
import java.lang.annotation.Annotation;
import java.lang.reflect.Method;
import org.jboss.logging.Logger;

/**
 * ADR-028 runtime fail-closed guard, the counterpart of {@link SchoolContextRequestFilter} for
 * platform endpoints: a /api resource method that is {@link WithoutSchoolContext} (and not
 * {@link WithoutSchoolContext#userLevel() user-level}) must have been granted a platform
 * permission by {@link CurrentPlatformAdmin#require(PlatformPermission)} during the request. If it
 * answers 2xx without that, the answer is replaced with a 500 problem without detail, so an endpoint
 * that forgets the check never returns data. Any non-2xx answer (for example a 403 or 404) is left
 * unchanged, so the guard can never weaken a rejection.
 *
 * <p>It runs after the resource method, so it stops the answer, not side effects: a forgotten check
 * on a mutation is still a programming error that the architecture rules and tests must catch.
 */
@Provider
public class PlatformAccessGuardResponseFilter implements ContainerResponseFilter {

    private static final Logger LOG = Logger.getLogger(PlatformAccessGuardResponseFilter.class);

    private final ResourceInfo resourceInfo;
    private final CurrentPlatformAdmin platformAdmin;
    private final ObjectMapper objectMapper;

    public PlatformAccessGuardResponseFilter(ResourceInfo resourceInfo, CurrentPlatformAdmin platformAdmin,
            ObjectMapper objectMapper) {
        this.resourceInfo = resourceInfo;
        this.platformAdmin = platformAdmin;
        this.objectMapper = objectMapper;
    }

    @Override
    public void filter(ContainerRequestContext requestContext, ContainerResponseContext responseContext) {
        if (!ActiveUserRequestFilter.isApiPath(requestContext.getUriInfo().getPath())
                || responseContext.getStatusInfo().getFamily() != Response.Status.Family.SUCCESSFUL) {
            return;
        }
        Method method = resourceInfo.getResourceMethod();
        WithoutSchoolContext optOut = method == null ? null : method.getAnnotation(WithoutSchoolContext.class);
        if (optOut == null || optOut.userLevel() || platformAdmin.granted()) {
            return;
        }
        LOG.errorf("Platform endpoint %s#%s answered %d without a platform permission check",
                method.getDeclaringClass().getName(), method.getName(), responseContext.getStatus());
        Problem problem = new Problem(ApiProblemExceptionMapper.TYPE, "Internal Server Error", 500, null, null, null,
                null);
        String body;
        try {
            body = objectMapper.writeValueAsString(problem);
        } catch (JsonProcessingException e) {
            throw new IllegalStateException("Problem serialisation failed", e);
        }
        for (String header : new String[] {HttpHeaders.LOCATION, HttpHeaders.ETAG, HttpHeaders.LAST_MODIFIED,
                HttpHeaders.CONTENT_LOCATION, HttpHeaders.CONTENT_TYPE, HttpHeaders.CONTENT_LENGTH}) {
            responseContext.getHeaders().remove(header);
        }
        responseContext.setStatus(500);
        responseContext.setEntity(body, new Annotation[0], MediaType.valueOf(Problem.MEDIA_TYPE));
    }
}
