package com.acme.schoolplatform.keycloak.smsotp;

import org.keycloak.provider.Provider;
import org.keycloak.provider.ProviderFactory;
import org.keycloak.provider.Spi;

/**
 * Registers the {@code sms-sender} SPI. Which provider is used must be configured explicitly
 * ({@code KC_SPI_SMS_SENDER__PROVIDER}); {@link PhoneOtpAuthenticatorFactory#postInit} fails
 * Keycloak's start-up when it is not.
 */
public class SmsSenderSpi implements Spi {

    public static final String NAME = "sms-sender";

    @Override
    public boolean isInternal() {
        return false;
    }

    @Override
    public String getName() {
        return NAME;
    }

    @Override
    public Class<? extends Provider> getProviderClass() {
        return SmsSender.class;
    }

    @Override
    @SuppressWarnings("rawtypes")
    public Class<? extends ProviderFactory> getProviderFactoryClass() {
        return SmsSenderFactory.class;
    }
}
