package com.acme.schoolplatform.keycloak.smsotp;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.security.SecureRandom;
import org.junit.jupiter.api.Test;

class ProofOfWorkTest {

    @Test
    void aSolutionHasTheRequiredZeroBitsAndOnlyFitsItsChallenge() {
        String challenge = ProofOfWork.newChallenge(new SecureRandom());
        String other = ProofOfWork.newChallenge(new SecureRandom());
        assertEquals(32, challenge.length());
        assertNotEquals(challenge, other);
        String solution = ProofOfWork.solve(challenge, 12);
        assertTrue(ProofOfWork.verify(challenge, solution, 12));
        assertFalse(ProofOfWork.verify(challenge, solution, 30), "a harder challenge is not met by chance");
    }

    @Test
    void malformedInputIsRejected() {
        assertFalse(ProofOfWork.verify(null, "1", 0));
        assertFalse(ProofOfWork.verify("abc", null, 0));
        assertFalse(ProofOfWork.verify("abc", "", 0));
        assertFalse(ProofOfWork.verify("abc", "-1", 0));
        assertFalse(ProofOfWork.verify("abc", "1e5", 0));
        assertFalse(ProofOfWork.verify("abc", "1234567890123", 0), "at most 12 digits");
        assertTrue(ProofOfWork.verify("abc", "7", 0));
    }

    @Test
    void countsLeadingZeroBits() {
        assertEquals(0, ProofOfWork.leadingZeroBits(new byte[] {(byte) 0x80}));
        assertEquals(7, ProofOfWork.leadingZeroBits(new byte[] {1}));
        assertEquals(12, ProofOfWork.leadingZeroBits(new byte[] {0, 0x08}));
        assertEquals(16, ProofOfWork.leadingZeroBits(new byte[] {0, 0}));
    }
}
