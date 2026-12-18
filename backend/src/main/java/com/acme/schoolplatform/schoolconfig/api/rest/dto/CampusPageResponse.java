package com.acme.schoolplatform.schoolconfig.api.rest.dto;

import com.acme.schoolplatform.schoolconfig.domain.Campus;
import com.acme.schoolplatform.shared.api.PageMeta;
import com.acme.schoolplatform.shared.persistence.PageResult;
import java.util.List;

/** Contract {@code CampusPage}. */
public record CampusPageResponse(List<CampusResponse> items, PageMeta page) {

    public static CampusPageResponse of(PageResult<Campus> result) {
        return new CampusPageResponse(result.items().stream().map(CampusResponse::of).toList(), PageMeta.of(result));
    }
}
