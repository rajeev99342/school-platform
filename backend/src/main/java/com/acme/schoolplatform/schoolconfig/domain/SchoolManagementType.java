package com.acme.schoolplatform.schoolconfig.domain;

/** Management type (ADR-027). Closed set, byte-exact CHECK ck_schools_management_type (V4). */
public enum SchoolManagementType {
    PRIVATE_UNAIDED, PRIVATE_AIDED, GOVERNMENT, LOCAL_BODY, CENTRAL_GOVERNMENT, OTHER
}
