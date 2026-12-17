package com.acme.schoolplatform.shared.observability;

import static org.junit.jupiter.api.Assertions.assertArrayEquals;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertSame;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.PrintWriter;
import java.io.StringWriter;
import java.util.logging.Level;
import org.jboss.logmanager.ExtLogRecord;
import org.junit.jupiter.api.Test;

class TokenRedactingLogFilterTest {

    /** Synthetic, unsigned example token (header.payload.signature shape only). */
    private static final String TOKEN =
            "eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJkZXYudGVhY2hlciJ9.c2lnbmF0dXJlLXBsYWNlaG9sZGVy";
    /** Synthetic JWE shape: header.encryptedKey.iv.ciphertext.tag. */
    private static final String JWE =
            "eyJhbGciOiJSU0EtT0FFUCIsImVuYyI6IkEyNTZHQ00ifQ.a2V5a2V5a2V5.aXZpdml2.Y2lwaGVydGV4dA.dGFndGFn";

    private final TokenRedactingLogFilter filter = new TokenRedactingLogFilter();

    private static ExtLogRecord record(String message) {
        return new ExtLogRecord(Level.INFO, message, ExtLogRecord.FormatStyle.NO_FORMAT,
                TokenRedactingLogFilterTest.class.getName());
    }

    @Test
    void redactsJwtInPrintfStyleParameters() {
        ExtLogRecord record = new ExtLogRecord(Level.WARNING, "Token verification has failed: %s",
                ExtLogRecord.FormatStyle.PRINTF, getClass().getName());
        record.setParameters(new Object[] {"Invalid JWS Signature: ->" + TOKEN});

        assertTrue(filter.isLoggable(record));
        assertEquals("Token verification has failed: Invalid JWS Signature: ->[REDACTED-JWT]",
                record.getFormattedMessage());
    }

    @Test
    void redactsAccessTokenQueryParameterInAccessLog() {
        ExtLogRecord record = record("\"GET /api/v1/me?access_token=" + TOKEN + "&page=2 HTTP/1.1\" 401 -");

        assertTrue(filter.isLoggable(record));
        assertEquals("\"GET /api/v1/me?access_token=[REDACTED]&page=2 HTTP/1.1\" 401 -",
                record.getFormattedMessage());
    }

    @Test
    void redactsOpaqueTokenQueryParameters() {
        ExtLogRecord record = record("GET /cb?id_token=opaqueValue123&refresh_token=r-456 x");
        filter.isLoggable(record);
        assertEquals("GET /cb?id_token=[REDACTED]&refresh_token=[REDACTED] x", record.getFormattedMessage());
    }

    @Test
    void redactsFullJweIncludingAllFiveSegments() {
        assertEquals("token is [REDACTED-JWT] end", TokenRedactingLogFilter.redact("token is " + JWE + " end"));
    }

    @Test
    void redactsOpaqueBearerCredential() {
        assertEquals("Authorization: Bearer [REDACTED]",
                TokenRedactingLogFilter.redact("Authorization: Bearer opaque-token_value.123"));
    }

    @Test
    void redactsTokensInExceptionChainButKeepsClassNamesAndStackTraces() {
        IllegalStateException cause = new IllegalStateException("bad signature ->" + TOKEN);
        RuntimeException thrown = new RuntimeException("verification failed", cause);
        thrown.addSuppressed(new IllegalArgumentException("Bearer abc.def"));
        ExtLogRecord record = record("request failed");
        record.setThrown(thrown);

        assertTrue(filter.isLoggable(record));
        Throwable logged = record.getThrown();
        StringWriter out = new StringWriter();
        logged.printStackTrace(new PrintWriter(out));
        String printed = out.toString();

        assertFalse(printed.contains(TOKEN));
        assertFalse(printed.contains("abc.def"));
        assertTrue(printed.contains("java.lang.RuntimeException: verification failed"));
        assertTrue(printed.contains("Caused by: java.lang.IllegalStateException: bad signature ->[REDACTED-JWT]"));
        assertTrue(printed.contains("java.lang.IllegalArgumentException: Bearer [REDACTED]"));
        assertArrayEquals(thrown.getStackTrace(), logged.getStackTrace());
        assertArrayEquals(cause.getStackTrace(), logged.getCause().getStackTrace());
    }

    @Test
    void leavesExceptionsWithoutTokensUntouched() {
        RuntimeException thrown = new RuntimeException("database unavailable");
        ExtLogRecord record = record("request failed");
        record.setThrown(thrown);
        filter.isLoggable(record);
        assertSame(thrown, record.getThrown());
    }

    @Test
    void leavesOrdinaryMessagesUntouched() {
        ExtLogRecord record = new ExtLogRecord(Level.INFO, "Listening on: {0}",
                ExtLogRecord.FormatStyle.MESSAGE_FORMAT, getClass().getName());
        record.setParameters(new Object[] {"http://localhost:8080"});

        assertTrue(filter.isLoggable(record));
        assertEquals("Listening on: http://localhost:8080", record.getFormattedMessage());
    }
}
