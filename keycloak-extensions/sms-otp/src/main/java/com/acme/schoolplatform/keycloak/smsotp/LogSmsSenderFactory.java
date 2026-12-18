package com.acme.schoolplatform.keycloak.smsotp;

import org.jboss.logging.Logger;
import org.keycloak.Config;
import org.keycloak.common.util.Environment;
import org.keycloak.models.KeycloakSession;
import org.keycloak.models.KeycloakSessionFactory;

/**
 * Development-only {@code sms-sender} provider {@code log}: writes the text (with the OTP) to the
 * Keycloak log instead of sending it. When it is the selected provider
 * ({@code KC_SPI_SMS_SENDER__PROVIDER=log}) it refuses to start unless Keycloak runs in dev mode
 * ({@code start-dev}) and {@code KC_SPI_SMS_SENDER__LOG__ENABLED=true}; Compose is the only place
 * that sets the flag. When another provider is selected, Keycloak still loads this factory, but it
 * stays inactive and never creates a sender (V8-01). This log line is the one place a full number
 * and an OTP may be logged.
 */
public class LogSmsSenderFactory implements SmsSenderFactory {

    public static final String ID = "log";
    private static final Logger LOG = Logger.getLogger(LogSmsSenderFactory.class);

    private boolean active;

    @Override
    public void init(Config.Scope config) {
        if (!ID.equals(Config.getProvider(SmsSenderSpi.NAME))) {
            active = false;
            return;
        }
        boolean enabled = Boolean.TRUE.equals(config.getBoolean("enabled", false));
        if (!enabled || !Environment.isDevMode()) {
            throw new IllegalStateException("sms-sender provider 'log' is for local development only: it needs "
                    + "Keycloak in dev mode (start-dev) and KC_SPI_SMS_SENDER__LOG__ENABLED=true");
        }
        active = true;
        LOG.warn("sms-sender 'log' is active: OTP texts are written to this log and no SMS is sent (dev only)");
    }

    @Override
    public SmsSender create(KeycloakSession session) {
        if (!active) {
            throw new IllegalStateException("sms-sender provider 'log' is not the selected provider");
        }
        return (number, message) -> LOG.infof("[DEV SMS] to=%s text=%s", number, message);
    }

    @Override
    public void postInit(KeycloakSessionFactory factory) {
    }

    @Override
    public void close() {
    }

    @Override
    public String getId() {
        return ID;
    }
}
