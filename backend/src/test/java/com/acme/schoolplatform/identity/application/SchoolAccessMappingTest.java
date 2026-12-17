package com.acme.schoolplatform.identity.application;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import com.acme.schoolplatform.identity.domain.ActiveMembershipRoles;
import com.acme.schoolplatform.identity.domain.RoleCode;
import com.acme.schoolplatform.identity.domain.RolePermissions;
import com.acme.schoolplatform.shared.auth.SchoolAccess;
import java.util.List;
import java.util.Optional;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/**
 * Unit level: V3's CHECK keeps unknown role codes out of the database, so the "unknown code" rules
 * are verified on the row-to-access mapping (ADR-017).
 */
class SchoolAccessMappingTest {

    private static final Long SCHOOL = 4000001000001L;
    private static final Long MEMBERSHIP = 4000003000001L;
    private static final Long USER = 4000002000001L;

    private static ActiveMembershipRoles rows(String... codes) {
        return new ActiveMembershipRoles(SCHOOL, MEMBERSHIP, USER, List.of(codes));
    }

    @Test
    void unknownCodesAreIgnoredAndKnownOnesStillApply() {
        SchoolAccess access = ResolveSchoolAccess.toAccess(rows("TEACHER", "LIBRARIAN", "teacher")).orElseThrow();
        assertEquals(RolePermissions.of(RoleCode.TEACHER), access.permissions());
        assertEquals(SCHOOL, access.schoolId());
        assertEquals(MEMBERSHIP, access.membershipId());
        assertEquals(USER, access.userId());
    }

    @ParameterizedTest
    @ValueSource(strings = {"PLATFORM_SUPER_ADMIN", "TEACHER ", "admin", "", "ALL"})
    void onlyUnknownCodesGiveNoAccessNeverADefaultRole(String code) {
        assertTrue(ResolveSchoolAccess.toAccess(rows(code)).isEmpty());
    }

    @Test
    void noRolesGiveNoAccess() {
        assertTrue(ResolveSchoolAccess.toAccess(rows()).isEmpty());
    }

    @Test
    void idsMustBeCanonicalPositiveDecimals() {
        assertEquals(Optional.of(4000001000001L), Ids.canonicalId("4000001000001"));
        assertEquals(Optional.of(1L), Ids.canonicalId("1"));
        assertEquals(Optional.of(Ids.MAX_ID), Ids.canonicalId("9007199254740991"));
        for (String bad : new String[] {null, "", " ", "abc", "0", "-1", "+1", "01", " 1", "1 ", "1.0", "1e3",
                "0x10", "\u0661", "9007199254740992", "9223372036854775807", "99999999999999999999",
                "44444444-0000-4000-8000-00000000a001"}) {
            assertTrue(Ids.canonicalId(bad).isEmpty(), String.valueOf(bad));
        }
    }
}
