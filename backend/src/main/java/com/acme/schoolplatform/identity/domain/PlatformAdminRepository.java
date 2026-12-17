package com.acme.schoolplatform.identity.domain;


/** Persistence port for the global platform_admins registry (not school-scoped). */
public interface PlatformAdminRepository {

    boolean isPlatformAdmin(Long userId);
}
