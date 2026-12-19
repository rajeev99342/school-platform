package com.acme.schoolplatform.shared.api;

import com.acme.schoolplatform.shared.persistence.PageResult;

/** Contract {@code PageMeta}. */
public record PageMeta(int page, int size, long totalElements, int totalPages) {

    public static PageMeta of(PageResult<?> result) {
        return new PageMeta(result.page(), result.size(), result.totalElements(), result.totalPages());
    }
}
