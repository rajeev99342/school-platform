package com.acme.schoolplatform.keycloak.smsotp;

import org.keycloak.provider.ProviderFactory;

/** Factory type of the {@code sms-sender} SPI. */
public interface SmsSenderFactory extends ProviderFactory<SmsSender> {
}
