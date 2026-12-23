package com.acme.schoolplatform.shared.persistence;

import java.util.List;

/** One page of a list query: zero-based {@code page}, page {@code size} and the total row count. */
public record PageResult<T>(List<T> items, int page, int size, long totalElements) {

    public PageResult {
        items = List.copyOf(items);
    }

    public int totalPages() {
        return size == 0 ? 0 : (int) ((totalElements + size - 1) / size);
    }
}
