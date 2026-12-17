package com.acme.schoolplatform.shared.observability;

import io.quarkus.logging.LoggingFilter;
import java.util.Collections;
import java.util.IdentityHashMap;
import java.util.Set;
import java.util.logging.Filter;
import java.util.logging.LogRecord;
import java.util.logging.SimpleFormatter;
import java.util.regex.Pattern;
import org.jboss.logmanager.ExtLogRecord;

/**
 * Redacts bearer tokens, JWS/JWE compact tokens and token query parameters from log records,
 * including exception messages, before they are written. It never drops a record.
 * Quarkus OIDC logs the raw token when a signature check fails, and the access log includes query
 * strings (for example a rejected {@code ?access_token=}).
 *
 * <p>Attached to the console handler only ({@code quarkus.log.console.filter=token-redaction});
 * any file or syslog handler enabled later must reference the same filter.
 */
@LoggingFilter(name = "token-redaction")
public final class TokenRedactingLogFilter implements Filter {

    /** JWS (3 segments) and JWE (5 segments) compact serialisations; the header is base64url JSON. */
    private static final Pattern JWT = Pattern.compile("eyJ[A-Za-z0-9_-]{4,}(?:\\.[A-Za-z0-9_-]*){1,4}");
    /** Any value of an OAuth token parameter, including opaque tokens. */
    private static final Pattern TOKEN_PARAM =
            Pattern.compile("(?i)\\b(access_token|id_token|refresh_token|token)=[^&\\s\"']+");
    private static final Pattern BEARER = Pattern.compile("(?i)\\bbearer\\s+[A-Za-z0-9._~+/=-]+");
    private static final SimpleFormatter FORMATTER = new SimpleFormatter();

    @Override
    public boolean isLoggable(LogRecord record) {
        try {
            redactMessage(record);
            Throwable thrown = record.getThrown();
            if (thrown != null) {
                record.setThrown(redact(thrown, Collections.newSetFromMap(new IdentityHashMap<>())));
            }
        } catch (RuntimeException ignored) {
            // Redaction must never prevent a record from being logged.
        }
        return true;
    }

    private static void redactMessage(LogRecord record) {
        String formatted = record instanceof ExtLogRecord ext
                ? ext.getFormattedMessage()
                : FORMATTER.formatMessage(record);
        if (formatted == null) {
            return;
        }
        String redacted = redact(formatted);
        if (!redacted.equals(formatted)) {
            record.setParameters(null);
            record.setResourceBundle(null);
            if (record instanceof ExtLogRecord ext) {
                ext.setMessage(redacted, ExtLogRecord.FormatStyle.NO_FORMAT);
            } else {
                record.setMessage(redacted);
            }
        }
    }

    static String redact(String message) {
        String result = TOKEN_PARAM.matcher(message).replaceAll("$1=[REDACTED]");
        result = JWT.matcher(result).replaceAll("[REDACTED-JWT]");
        return BEARER.matcher(result).replaceAll("Bearer [REDACTED]");
    }

    /**
     * Returns the throwable unchanged when no message in its cause/suppressed chain contains a token.
     * Otherwise returns a copy with redacted messages that keeps the class names and stack traces.
     */
    static Throwable redact(Throwable thrown, Set<Throwable> seen) {
        if (thrown == null || !containsToken(thrown, Collections.newSetFromMap(new IdentityHashMap<>()))) {
            return thrown;
        }
        return redactAlways(thrown, seen);
    }

    private static Throwable redactAlways(Throwable thrown, Set<Throwable> seen) {
        if (thrown == null || !seen.add(thrown)) {
            return null;
        }
        String message = thrown.getMessage();
        RedactedThrowable copy = new RedactedThrowable(thrown.getClass().getName(),
                message == null ? null : redact(message), redactAlways(thrown.getCause(), seen));
        copy.setStackTrace(thrown.getStackTrace());
        for (Throwable suppressed : thrown.getSuppressed()) {
            Throwable redacted = redactAlways(suppressed, seen);
            if (redacted != null) {
                copy.addSuppressed(redacted);
            }
        }
        return copy;
    }

    private static boolean containsToken(Throwable thrown, Set<Throwable> seen) {
        if (thrown == null || !seen.add(thrown)) {
            return false;
        }
        String message = thrown.getMessage();
        if (message != null && !redact(message).equals(message)) {
            return true;
        }
        for (Throwable suppressed : thrown.getSuppressed()) {
            if (containsToken(suppressed, seen)) {
                return true;
            }
        }
        return containsToken(thrown.getCause(), seen);
    }

    /** Stand-in that prints like the original exception ("class: message") with a redacted message. */
    static final class RedactedThrowable extends Throwable {
        private final String originalClassName;

        RedactedThrowable(String originalClassName, String message, Throwable cause) {
            super(message, cause, true, true);
            this.originalClassName = originalClassName;
        }

        @Override
        public synchronized Throwable fillInStackTrace() {
            return this; // the original stack trace is copied in
        }

        @Override
        public String toString() {
            String message = getMessage();
            return message == null ? originalClassName : originalClassName + ": " + message;
        }
    }
}
