package com.acme.schoolplatform.identity.application;

import com.acme.schoolplatform.identity.domain.InvalidOidcIdentityException;
import com.acme.schoolplatform.identity.domain.OidcIdentity;
import com.acme.schoolplatform.identity.domain.User;
import com.acme.schoolplatform.shared.auth.PrincipalResolver;
import com.acme.schoolplatform.shared.auth.ResolvedPrincipal;
import io.quarkus.security.AuthenticationFailedException;
import io.quarkus.security.identity.SecurityIdentity;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.json.JsonString;
import org.eclipse.microprofile.jwt.JsonWebToken;
import org.jboss.logging.Logger;

/**
 * Reads the identity key from the validated access token: {@code iss} via
 * {@link JsonWebToken#getIssuer()} and the raw {@code sub} claim, which must be a JSON string.
 * {@link JsonWebToken#getName()} is never used: it falls back to upn/preferred_username.
 *
 * <p>An unusable issuer or subject raises the same {@link AuthenticationFailedException} the OIDC
 * layer uses, so the 401 does not reveal why. Only the reason category is logged, never the value.
 */
@ApplicationScoped
public class OidcPrincipalResolver implements PrincipalResolver {

    private static final Logger LOG = Logger.getLogger(OidcPrincipalResolver.class);

    private final ResolveCurrentUser resolveCurrentUser;

    public OidcPrincipalResolver(ResolveCurrentUser resolveCurrentUser) {
        this.resolveCurrentUser = resolveCurrentUser;
    }

    @Override
    public ResolvedPrincipal resolve(SecurityIdentity identity) {
        User user = resolveCurrentUser.resolve(identityOf(identity));
        return new ResolvedPrincipal(user.id());
    }

    static OidcIdentity identityOf(SecurityIdentity identity) {
        if (!(identity.getPrincipal() instanceof JsonWebToken jwt)) {
            LOG.info("Rejected authenticated request: principal is not a JWT");
            throw new AuthenticationFailedException();
        }
        try {
            return OidcIdentity.of(jwt.getIssuer(), subjectOf(jwt.getClaim("sub")));
        } catch (InvalidOidcIdentityException e) {
            LOG.infof("Rejected access token: unusable identity claim (%s)", e.getMessage());
            throw new AuthenticationFailedException();
        }
    }

    private static String subjectOf(Object claim) {
        if (claim == null) {
            throw new InvalidOidcIdentityException(OidcIdentity.Part.SUBJECT,
                    InvalidOidcIdentityException.Reason.MISSING);
        }
        if (claim instanceof String value) {
            return value;
        }
        if (claim instanceof JsonString value) {
            return value.getString();
        }
        throw new InvalidOidcIdentityException(OidcIdentity.Part.SUBJECT,
                InvalidOidcIdentityException.Reason.NOT_A_STRING);
    }
}
