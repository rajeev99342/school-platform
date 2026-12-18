package com.acme.schoolplatform.keycloak.smsotp;

import static org.junit.jupiter.api.Assertions.assertDoesNotThrow;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertThrows;

import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.keycloak.Config;
import org.keycloak.common.util.Environment;

/** V8-01: the dev log sender must block a production start only when it is the selected provider. */
class LogSmsSenderFactoryTest {

    private static final String PROVIDER = "keycloak.sms-sender.provider";
    private static final String ENABLED = "keycloak.sms-sender.log.enabled";

    @BeforeEach
    void setUp() {
        Config.init(new Config.SystemPropertiesConfigProvider());
    }

    @AfterEach
    void tearDown() {
        System.clearProperty(PROVIDER);
        System.clearProperty(ENABLED);
        System.clearProperty(Environment.PROFILE);
    }

    private static LogSmsSenderFactory initFactory() {
        LogSmsSenderFactory factory = new LogSmsSenderFactory();
        factory.init(Config.scope("sms-sender", "log"));
        return factory;
    }

    @Test
    void anotherSelectedProviderStartsInProductionAndTheLogSenderStaysInactive() {
        System.setProperty(PROVIDER, "msg91");
        LogSmsSenderFactory factory = assertDoesNotThrow(LogSmsSenderFactoryTest::initFactory);
        assertThrows(IllegalStateException.class, () -> factory.create(null));
    }

    @Test
    void noSelectedProviderLeavesTheLogSenderInactive() {
        LogSmsSenderFactory factory = assertDoesNotThrow(LogSmsSenderFactoryTest::initFactory);
        assertThrows(IllegalStateException.class, () -> factory.create(null));
    }

    @Test
    void selectedInProductionRefusesToStartEvenWithTheFlag() {
        System.setProperty(PROVIDER, "log");
        System.setProperty(ENABLED, "true");
        assertThrows(IllegalStateException.class, LogSmsSenderFactoryTest::initFactory);
    }

    @Test
    void selectedInDevModeWithoutTheFlagRefusesToStart() {
        System.setProperty(PROVIDER, "log");
        System.setProperty(Environment.PROFILE, "dev");
        assertThrows(IllegalStateException.class, LogSmsSenderFactoryTest::initFactory);
    }

    @Test
    void selectedInDevModeWithTheFlagCreatesASender() {
        System.setProperty(PROVIDER, "log");
        System.setProperty(ENABLED, "true");
        System.setProperty(Environment.PROFILE, "dev");
        assertNotNull(initFactory().create(null));
    }
}
