package com.acme.schoolplatform.schoolconfig.api.rest.dto;

import com.acme.schoolplatform.schoolconfig.domain.AcademicYear;
import com.acme.schoolplatform.shared.api.PageMeta;
import com.acme.schoolplatform.shared.persistence.PageResult;
import java.util.List;

/** Contract {@code AcademicYearPage}. */
public record AcademicYearPageResponse(List<AcademicYearResponse> items, PageMeta page) {

    public static AcademicYearPageResponse of(PageResult<AcademicYear> result) {
        return new AcademicYearPageResponse(result.items().stream().map(AcademicYearResponse::of).toList(),
                PageMeta.of(result));
    }
}
