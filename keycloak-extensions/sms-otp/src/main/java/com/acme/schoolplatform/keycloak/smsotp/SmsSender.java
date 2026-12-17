package com.acme.schoolplatform.keycloak.smsotp;

import org.keycloak.provider.Provider;

/**
 * The {@code sms-sender} SPI (ADR-025): one method that sends a text to one E.164 number.
 * There is no default provider; production uses an MSG91 provider (Q-OTP-2, built with the
 * deployment work), development uses {@code log}. Implementations never log the message body or
 * the full number.
 */
public interface SmsSender extends Provider {

    /** Sends {@code message} to {@code e164Number}; throws {@link SmsSendException} when it was not accepted. */
    void send(String e164Number, String message) throws SmsSendException;

    @Override
    default void close() {
    }
}
