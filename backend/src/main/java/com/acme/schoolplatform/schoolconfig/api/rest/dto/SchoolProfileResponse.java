package com.acme.schoolplatform.schoolconfig.api.rest.dto;

import com.acme.schoolplatform.schoolconfig.domain.SchoolProfile;
import java.time.Instant;

/** Contract {@code SchoolProfile}. Unset optional fields are serialised as null. */
public record SchoolProfileResponse(Long id, String code, Instant codeFinalizedAt, String name, String shortName,
        String board, String managementType, String affiliationNumber, String udiseCode, Integer establishedYear,
        String mediumOfInstruction, String contactPhone, String contactEmail, String website, String timezone,
        String defaultLanguage, String status, long version) {

    public static SchoolProfileResponse of(SchoolProfile p) {
        return new SchoolProfileResponse(p.id(), p.code(), p.codeFinalizedAt(), p.name(), p.shortName(),
                p.board().name(), p.managementType() == null ? null : p.managementType().name(), p.affiliationNumber(),
                p.udiseCode(), p.establishedYear() == null ? null : p.establishedYear().intValue(),
                p.mediumOfInstruction(), p.contactPhone(), p.contactEmail(), p.website(), p.timezone(),
                p.defaultLanguage(), p.status(), p.version());
    }

    @Override
    public String toString() {
        return "SchoolProfileResponse[id=" + id + "]";
    }
}
