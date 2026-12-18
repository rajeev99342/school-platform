package com.acme.schoolplatform.keycloak.smsotp;

import org.keycloak.models.SingleUseObjectProvider;

/**
 * A fixed-window counter built from single-use slots (ADR-025). Using one unit of a limit means
 * claiming the slot {@code <prefix>:<n>} with {@code putIfAbsent}, for the first free n in
 * 1..limit. Claims are atomic in Keycloak's {@link SingleUseObjectProvider} (they are not
 * deferred to the end of the transaction), so concurrent callers never claim the same slot and
 * never claim more than {@code limit} slots: there is no get-then-put.
 */
final class SlotCounter {

    private SlotCounter() {
    }

    /**
     * Claims one slot. Returns the claimed slot key, or {@code null} when all {@code limit} slots
     * of this window are taken.
     */
    static String claim(SingleUseObjectProvider store, String prefix, int limit, long ttlSeconds) {
        if (limit <= 0) {
            return null;
        }
        // Slots are taken in order, so a binary search over contains() finds a good starting
        // point; the putIfAbsent loop below is what guarantees correctness.
        int low = 1;
        int high = limit;
        while (low < high) {
            int mid = (low + high) >>> 1;
            if (store.contains(slot(prefix, mid))) {
                low = mid + 1;
            } else {
                high = mid;
            }
        }
        for (int n = low; n <= limit; n++) {
            String key = slot(prefix, n);
            if (store.putIfAbsent(key, ttlSeconds)) {
                return key;
            }
        }
        return null;
    }

    /**
     * Whether at least {@code count} units of this window are used. Slots are claimed in order, so
     * slot {@code count} being taken means {@code count} or more are used. One lookup, no claim.
     */
    static boolean taken(SingleUseObjectProvider store, String prefix, int count) {
        return count <= 0 || store.contains(slot(prefix, count));
    }

    /** The slot number of a key returned by {@link #claim}. */
    static int index(String slotKey) {
        return Integer.parseInt(slotKey.substring(slotKey.lastIndexOf(':') + 1));
    }

    /** The window prefix for a fixed window of {@code windowSeconds} containing {@code nowSeconds}. */
    static String window(String prefix, long nowSeconds, long windowSeconds) {
        return prefix + ":" + (nowSeconds / windowSeconds);
    }

    private static String slot(String prefix, int n) {
        return prefix + ":" + n;
    }
}
