package com.acme.schoolplatform.schoolconfig.api.rest.dto;

import com.acme.schoolplatform.schoolconfig.domain.Campus;

/** Contract {@code Campus}. No schoolId: the school is the one selected by X-School-Id. */
public record CampusResponse(Long id, String code, String name, PostalAddressResponse address, boolean isDefault,
        String status, long version) {

    public static CampusResponse of(Campus c) {
        return new CampusResponse(c.id(), c.code(), c.name(), PostalAddressResponse.of(c.address()), c.isDefault(),
                c.status().name(), c.version());
    }
}
