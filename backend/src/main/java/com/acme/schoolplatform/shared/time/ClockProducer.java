package com.acme.schoolplatform.shared.time;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.enterprise.inject.Produces;
import java.time.Clock;

/**
 * The application clock: always UTC (ADR-013). Inject {@link Clock} instead of calling
 * {@code Instant.now()} so tests can fix or move time ({@code QuarkusMock.installMockForType}).
 */
@ApplicationScoped
public class ClockProducer {

    @Produces
    @ApplicationScoped
    Clock clock() {
        return Clock.systemUTC();
    }
}
