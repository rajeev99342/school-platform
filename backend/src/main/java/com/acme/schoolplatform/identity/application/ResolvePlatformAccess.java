package com.acme.schoolplatform.identity.application;

import com.acme.schoolplatform.identity.domain.PlatformAdminRepository;
import com.acme.schoolplatform.identity.domain.RolePermissions;
import com.acme.schoolplatform.shared.auth.PlatformAccess;
import com.acme.schoolplatform.shared.auth.PlatformAccessResolver;
import io.quarkus.narayana.jta.QuarkusTransaction;
import jakarta.enterprise.context.ApplicationScoped;
import java.util.Optional;

/** M1-03: platform-admin check against the app-owned platform_admins registry, read per call. */
@ApplicationScoped
public class ResolvePlatformAccess implements PlatformAccessResolver {

    private final PlatformAdminRepository platformAdmins;

    public ResolvePlatformAccess(PlatformAdminRepository platformAdmins) {
        this.platformAdmins = platformAdmins;
    }

    @Override
    public Optional<PlatformAccess> resolve(String userId) {
        Optional<Long> user = Ids.canonicalId(userId);
        if (user.isEmpty()) {
            return Optional.empty();
        }
        boolean admin = QuarkusTransaction.requiringNew().call(() -> platformAdmins.isPlatformAdmin(user.get()));
        return admin ? Optional.of(new PlatformAccess(user.get(), RolePermissions.platformAdmin())) : Optional.empty();
    }
}
