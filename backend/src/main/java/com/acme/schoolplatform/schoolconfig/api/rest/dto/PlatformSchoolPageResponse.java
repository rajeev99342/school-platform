package com.acme.schoolplatform.schoolconfig.api.rest.dto;

import com.acme.schoolplatform.schoolconfig.application.PlatformSchool;
import com.acme.schoolplatform.shared.api.PageMeta;
import com.acme.schoolplatform.shared.persistence.PageResult;
import java.util.List;

/** Contract {@code PlatformSchoolPage}. */
public record PlatformSchoolPageResponse(List<PlatformSchoolResponse> items, PageMeta page) {

    public static PlatformSchoolPageResponse of(PageResult<PlatformSchool> result) {
        return new PlatformSchoolPageResponse(result.items().stream().map(PlatformSchoolResponse::of).toList(),
                PageMeta.of(result));
    }
}
