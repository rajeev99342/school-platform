package com.acme.schoolplatform.keycloak.smsotp;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertNull;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.concurrent.Callable;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import org.junit.jupiter.api.RepeatedTest;
import org.junit.jupiter.api.Test;

class SlotCounterTest {

    private final FakeSingleUseStore store = new FakeSingleUseStore();

    @Test
    void claimsExactlyLimitSlotsThenRefuses() {
        Set<String> claimed = new HashSet<>();
        for (int i = 0; i < 5; i++) {
            String slot = SlotCounter.claim(store, "w", 5, 60);
            assertNotNull(slot);
            claimed.add(slot);
        }
        assertEquals(5, claimed.size());
        assertNull(SlotCounter.claim(store, "w", 5, 60));
        assertNull(SlotCounter.claim(store, "w", 0, 60));
    }

    @Test
    void slotsFreeAgainAfterTheirLifespan() {
        for (int i = 0; i < 3; i++) {
            SlotCounter.claim(store, "w", 3, 60);
        }
        assertNull(SlotCounter.claim(store, "w", 3, 60));
        store.advance(61);
        assertNotNull(SlotCounter.claim(store, "w", 3, 60));
    }

    @Test
    void aRemovedSlotCanBeReused() {
        String first = SlotCounter.claim(store, "w", 2, 60);
        SlotCounter.claim(store, "w", 2, 60);
        store.remove(first);
        assertEquals(first, SlotCounter.claim(store, "w", 2, 60));
        assertNull(SlotCounter.claim(store, "w", 2, 60));
    }

    @Test
    void windowsAreFixed() {
        assertEquals("p:500", SlotCounter.window("p", 1_800_000, 3_600));
        assertEquals("p:500", SlotCounter.window("p", 1_803_599, 3_600));
        assertEquals("p:501", SlotCounter.window("p", 1_803_600, 3_600));
    }

    @RepeatedTest(20)
    void concurrentClaimsNeverExceedTheLimit() throws Exception {
        int threads = 32;
        int attemptsPerThread = 20;
        int limit = 100;
        ExecutorService pool = Executors.newFixedThreadPool(threads);
        CountDownLatch start = new CountDownLatch(1);
        List<Callable<List<String>>> tasks = new ArrayList<>();
        for (int t = 0; t < threads; t++) {
            tasks.add(() -> {
                start.await();
                List<String> mine = new ArrayList<>();
                for (int i = 0; i < attemptsPerThread; i++) {
                    String slot = SlotCounter.claim(store, "c", limit, 60);
                    if (slot != null) {
                        mine.add(slot);
                    }
                }
                return mine;
            });
        }
        List<Future<List<String>>> futures = new ArrayList<>();
        for (Callable<List<String>> task : tasks) {
            futures.add(pool.submit(task));
        }
        start.countDown();
        List<String> all = new ArrayList<>();
        for (Future<List<String>> future : futures) {
            all.addAll(future.get());
        }
        pool.shutdown();
        assertEquals(limit, all.size(), "exactly the limit is granted under contention");
        assertEquals(limit, new HashSet<>(all).size(), "no slot is granted twice");
    }
}
