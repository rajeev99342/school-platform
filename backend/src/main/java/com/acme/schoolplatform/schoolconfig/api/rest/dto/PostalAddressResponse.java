package com.acme.schoolplatform.schoolconfig.api.rest.dto;

import com.acme.schoolplatform.schoolconfig.domain.PostalAddress;

/** Contract {@code PostalAddress}. */
public record PostalAddressResponse(String line1, String line2, String city, String district, String state,
        String pinCode, String mapUrl) {

    public static PostalAddressResponse of(PostalAddress a) {
        return new PostalAddressResponse(a.line1(), a.line2(), a.city(), a.district(), a.state(), a.pinCode(),
                a.mapUrl());
    }
}
