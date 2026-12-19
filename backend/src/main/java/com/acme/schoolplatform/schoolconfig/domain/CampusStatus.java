package com.acme.schoolplatform.schoolconfig.domain;

/** Campuses are never deleted; INACTIVE replaces deletion (ADR-027). CHECK ck_campuses_status (V5). */
public enum CampusStatus {
    ACTIVE, INACTIVE
}
