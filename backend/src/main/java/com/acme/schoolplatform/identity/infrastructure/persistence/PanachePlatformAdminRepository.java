package com.acme.schoolplatform.identity.infrastructure.persistence;

import com.acme.schoolplatform.identity.domain.PlatformAdminRepository;
import io.quarkus.hibernate.orm.panache.PanacheRepositoryBase;
import jakarta.enterprise.context.ApplicationScoped;

@ApplicationScoped
public class PanachePlatformAdminRepository
        implements PlatformAdminRepository, PanacheRepositoryBase<PlatformAdminEntity, Long> {

    @Override
    public boolean isPlatformAdmin(Long userId) {
        return count("userId", userId) > 0;
    }
}
