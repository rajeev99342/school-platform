package com.acme.schoolplatform.integration.persistence;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

import io.quarkus.test.junit.QuarkusTest;
import jakarta.inject.Inject;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.Arrays;
import java.util.List;
import javax.sql.DataSource;
import org.flywaydb.core.Flyway;
import org.flywaydb.core.api.MigrationInfo;
import org.flywaydb.core.api.MigrationState;
import org.junit.jupiter.api.Test;

/** M1-07/M1-03/M2-01/M2-01b/M2-02: Flyway applies V1 to V7 at test start on Dev Services MySQL 8.4; no dev seed in tests. */
@QuarkusTest
class FlywayMigrationTest {

    @Inject
    Flyway flyway;

    @Inject
    DataSource dataSource;

    @Test
    void latestMigrationIsAppliedAndNothingIsPending() {
        MigrationInfo current = flyway.info().current();
        assertNotNull(current, "no migration applied");
        assertEquals("7", current.getVersion().getVersion());
        assertEquals("m2 academic structure", current.getDescription());
        assertEquals(MigrationState.SUCCESS, current.getState());
        assertEquals(0, flyway.info().pending().length);
    }

    @Test
    void onlyVersionedMigrationsFromDbMigrationAreApplied() {
        List<MigrationInfo> applied = Arrays.asList(flyway.info().applied());
        assertEquals(List.of("db/migration/V1__m1_identity_tenancy.sql",
                        "db/migration/V2__m1_fix_audit_acting_for_check.sql",
                        "db/migration/V3__m1_non_teaching_staff_role.sql",
                        "db/migration/V4__m2_school_profile.sql",
                        "db/migration/V5__m2_campuses.sql",
                        "db/migration/V6__m2_school_code_finalization.sql",
                        "db/migration/V7__m2_academic_structure.sql"),
                applied.stream().map(MigrationInfo::getScript).toList());
        assertEquals(List.of("1", "2", "3", "4", "5", "6", "7"),
                applied.stream().map(info -> info.getVersion().getVersion()).toList());
        assertTrue(applied.stream().allMatch(info -> info.getState() == MigrationState.SUCCESS));
        assertEquals(List.of("classpath:db/migration"),
                Arrays.stream(flyway.getConfiguration().getLocations()).map(Object::toString).toList());
    }

    @Test
    void roleCodeCheckIsByteExactAndIncludesNonTeachingStaff() throws SQLException {
        try (Connection connection = dataSource.getConnection();
                Statement statement = connection.createStatement();
                ResultSet rs = statement.executeQuery(
                        "SELECT check_clause FROM information_schema.check_constraints"
                        + " WHERE constraint_schema = DATABASE()"
                        + " AND constraint_name = 'ck_membership_roles_role_code'")) {
            assertTrue(rs.next(), "role code CHECK missing");
            String clause = rs.getString(1);
            assertTrue(clause.contains("NON_TEACHING_STAFF"), clause);
            assertTrue(clause.toLowerCase().contains("binary"), clause);
            assertTrue(!rs.next(), "more than one role code CHECK");
        }
    }

    @Test
    void schoolStatusCheckIsByteExact() throws SQLException {
        try (Connection connection = dataSource.getConnection();
                Statement statement = connection.createStatement();
                ResultSet rs = statement.executeQuery(
                        "SELECT check_clause FROM information_schema.check_constraints"
                        + " WHERE constraint_schema = DATABASE() AND constraint_name = 'ck_schools_status'")) {
            assertTrue(rs.next(), "school status CHECK missing");
            assertTrue(rs.getString(1).toLowerCase().contains("binary"), rs.getString(1));
        }
    }

    @Test
    void noDevSeedRowsExistInTests() throws SQLException {
        assertEquals(0, count("SELECT COUNT(*) FROM schools WHERE code LIKE 'DEV-%'"));
        assertEquals(0, count("SELECT COUNT(*) FROM users WHERE oidc_issuer = 'http://localhost:8180/realms/school-platform'"));
        assertEquals(0, count("SELECT COUNT(*) FROM platform_admins"));
        assertEquals(0, count("SELECT COUNT(*) FROM campuses c JOIN schools s ON s.id = c.school_id"
                + " WHERE s.code LIKE 'DEV-%'"));
    }

    @Test
    void academicStructureTablesExistAndHaveNoDevSeedInTests() throws SQLException {
        for (String table : List.of("academic_years", "grade_levels", "sections", "subjects")) {
            assertEquals(1, count("SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE()"
                    + " AND table_name = '" + table + "'"), table);
            assertEquals(0, count("SELECT COUNT(*) FROM " + table + " t JOIN schools s ON s.id = t.school_id"
                    + " WHERE s.code LIKE 'DEV-%'"), table);
        }
    }

    @Test
    void sessionTimeZoneIsUtc() throws SQLException {
        try (Connection connection = dataSource.getConnection();
                Statement statement = connection.createStatement();
                ResultSet rs = statement.executeQuery(
                        "SELECT @@session.time_zone, TIMESTAMPDIFF(SECOND, UTC_TIMESTAMP(6), NOW(6))")) {
            rs.next();
            String zone = rs.getString(1);
            assertTrue(zone.equals("+00:00") || zone.equals("UTC"), "session time_zone was " + zone);
            assertEquals(0, rs.getLong(2), "NOW() differs from UTC_TIMESTAMP()");
        }
    }

    private long count(String sql) throws SQLException {
        try (Connection connection = dataSource.getConnection();
                Statement statement = connection.createStatement();
                ResultSet rs = statement.executeQuery(sql)) {
            rs.next();
            return rs.getLong(1);
        }
    }
}
