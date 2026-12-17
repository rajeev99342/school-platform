package com.acme.schoolplatform.keycloak.smsotp;

/** The SMS was not accepted by the provider. The message must not contain the number or the text. */
public class SmsSendException extends Exception {

    public SmsSendException(String message) {
        super(message);
    }

    public SmsSendException(String message, Throwable cause) {
        super(message, cause);
    }
}
