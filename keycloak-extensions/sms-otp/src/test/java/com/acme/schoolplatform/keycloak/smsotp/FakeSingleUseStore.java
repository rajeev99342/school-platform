package com.acme.schoolplatform.keycloak.smsotp;

import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicLong;
import org.keycloak.models.SingleUseObjectProvider;

/** In-memory SingleUseObjectProvider with atomic putIfAbsent and lifespans on a test clock. */
final class FakeSingleUseStore implements SingleUseObjectProvider {

    final AtomicLong nowSeconds = new AtomicLong(1_800_000_000L);
    private final ConcurrentHashMap<String, Long> expiries = new ConcurrentHashMap<>();

    @Override
    public boolean putIfAbsent(String key, long lifespanSeconds) {
        if (lifespanSeconds <= 0) {
            throw new IllegalArgumentException("lifespanInSeconds must be positive");
        }
        long now = nowSeconds.get();
        boolean[] inserted = {false};
        expiries.compute(key, (k, expiry) -> {
            if (expiry == null || expiry <= now) {
                inserted[0] = true;
                return now + lifespanSeconds;
            }
            return expiry;
        });
        return inserted[0];
    }

    @Override
    public boolean contains(String key) {
        Long expiry = expiries.get(key);
        return expiry != null && expiry > nowSeconds.get();
    }

    @Override
    public Map<String, String> remove(String key) {
        return expiries.remove(key) != null ? Map.of() : null;
    }

    @Override
    public void put(String key, long lifespanSeconds, Map<String, String> notes) {
        throw new UnsupportedOperationException("the extension must not use put (deferred, not atomic)");
    }

    @Override
    public Map<String, String> get(String key) {
        throw new UnsupportedOperationException("the extension must not use get-then-put");
    }

    @Override
    public boolean replace(String key, Map<String, String> notes) {
        throw new UnsupportedOperationException();
    }

    @Override
    public void close() {
    }

    Set<String> keys() {
        return expiries.keySet();
    }

    void advance(long seconds) {
        nowSeconds.addAndGet(seconds);
    }
}
