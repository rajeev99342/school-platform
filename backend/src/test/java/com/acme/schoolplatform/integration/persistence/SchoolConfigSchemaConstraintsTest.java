package com.acme.schoolplatform.integration.persistence;

import static com.acme.schoolplatform.integration.persistence.SqlFixtures.CHECK_VIOLATION;
import static com.acme.schoolplatform.integration.persistence.SqlFixtures.DUPLICATE_KEY;
import static com.acme.schoolplatform.integration.persistence.SqlFixtures.FOREIGN_KEY_VIOLATION;
import static org.junit.jupiter.api.Assertions.assertEquals;

import io.quarkus.test.junit.QuarkusTest;
import jakarta.inject.Inject;
import java.sql.Connection;
import java.sql.SQLException;
import javax.sql.DataSource;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/**
 * M2-01: V4 school profile CHECKs and V5 campus keys/CHECKs (ADR-027); M2-01b: V6
 * code_finalized_at and ck_schools_final_code (ADR-029). Each test rolls back.
 */
@QuarkusTest
class SchoolConfigSchemaConstraintsTest {

    private static final String SCHOOL_A = "1000011000001";
    private static final String SCHOOL_B = "1000011000002";
    private static final String UNKNOWN_SCHOOL = "1000011000999";
    private static final String CAMPUS =
            "INSERT INTO campuses (school_id, code, name, is_default, status) VALUES (?, ?, 'Campus', ?, ?)";

    @Inject
    DataSource dataSource;

    private Connection connection;
    private SqlFixtures db;

    @BeforeEach
    void openTransaction() throws SQLException {
        connection = dataSource.getConnection();
        connection.setAutoCommit(false);
        db = new SqlFixtures(connection);
        db.school(SCHOOL_A, "T-SCHOOLCONFIG-A", "ACTIVE");
        db.school(SCHOOL_B, "T-SCHOOLCONFIG-B", "ACTIVE");
    }

    @AfterEach
    void rollback() throws SQLException {
        connection.rollback();
        connection.close();
    }

    // --- schools (V4) -------------------------------------------------------------------------------

    @ParameterizedTest
    @ValueSource(strings = {"ACTIVE ", "active", "DELETED"})
    void schoolStatusCheckIsByteExact(String status) {
        db.assertSqlError(CHECK_VIOLATION, "UPDATE schools SET status = ? WHERE id = ?", status, SCHOOL_A);
    }

    @ParameterizedTest
    @ValueSource(strings = {"cbse", "CBSE ", "NIOS"})
    void boardCheckIsByteExact(String board) {
        db.assertSqlError(CHECK_VIOLATION, "UPDATE schools SET board = ? WHERE id = ?", board, SCHOOL_A);
    }

    @Test
    void boardDefaultsToCbseAndIsNotNull() throws SQLException {
        try (var rs = connection.createStatement().executeQuery("SELECT board FROM schools WHERE id = " + SCHOOL_A)) {
            rs.next();
            assertEquals("CBSE", rs.getString(1));
        }
        db.assertSqlError(1048, "UPDATE schools SET board = NULL WHERE id = ?", SCHOOL_A);
    }

    @ParameterizedTest
    @ValueSource(strings = {"private_unaided", "PRIVATE_UNAIDED ", "TRUST"})
    void managementTypeCheckIsByteExact(String value) {
        db.assertSqlError(CHECK_VIOLATION, "UPDATE schools SET management_type = ? WHERE id = ?", value, SCHOOL_A);
    }

    @Test
    void profileColumnChecks() throws SQLException {
        db.assertSqlError(CHECK_VIOLATION, "UPDATE schools SET udise_code = '1234567890' WHERE id = ?", SCHOOL_A);
        db.assertSqlError(CHECK_VIOLATION, "UPDATE schools SET established_year = 1799 WHERE id = ?", SCHOOL_A);
        db.assertSqlError(CHECK_VIOLATION, "UPDATE schools SET contact_phone_e164 = '9800000001' WHERE id = ?",
                SCHOOL_A);
        assertEquals(1, db.update("UPDATE schools SET udise_code = '12345678901', established_year = 1800,"
                + " contact_phone_e164 = '+919800000001', management_type = 'GOVERNMENT' WHERE id = ?", SCHOOL_A));
    }

    // --- school code finalization (V6) ------------------------------------------------------------

    private static final String FINALIZE =
            "UPDATE schools SET code = ?, code_finalized_at = '2026-12-18 05:30:00.123456' WHERE id = ?";

    @Test
    void codeFinalizedAtIsANullableMicrosecondDatetimeThatStartsNull() throws SQLException {
        try (var rs = connection.createStatement().executeQuery("SELECT DATA_TYPE, DATETIME_PRECISION, IS_NULLABLE,"
                + " COLUMN_DEFAULT FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE()"
                + " AND TABLE_NAME = 'schools' AND COLUMN_NAME = 'code_finalized_at'")) {
            org.junit.jupiter.api.Assertions.assertTrue(rs.next());
            assertEquals("datetime", rs.getString(1));
            assertEquals(6, rs.getInt(2));
            assertEquals("YES", rs.getString(3));
            org.junit.jupiter.api.Assertions.assertNull(rs.getString(4));
        }
        try (var rs = connection.createStatement().executeQuery(
                "SELECT code_finalized_at FROM schools WHERE id = " + SCHOOL_A)) {
            rs.next();
            org.junit.jupiter.api.Assertions.assertNull(rs.getString(1));
        }
    }

    @ParameterizedTest
    @ValueSource(strings = {"GVS-BLR", "ABCD", "1ABC", "ABCDEFGHIJKLMNOPQRST", "A-B-C"})
    void validFinalCodesAreAccepted(String code) throws SQLException {
        assertEquals(1, db.update(FINALIZE, code, SCHOOL_A));
    }

    @ParameterizedTest
    @ValueSource(strings = {"abc1", "Abcd", "ABCd", "TMP-ABCD2345", "TMP-ABCD", "AB--CD", "-ABC", "ABC-", "ABC",
            "AB_CD", "AB CD", "ABCD ", "ABCDEFGHIJKLMNOPQRSTU"})
    void finalizedRowsMustHaveAValidPermanentCode(String code) {
        // The 'c' flag makes the check case-sensitive although the column collation is ai_ci.
        db.assertSqlError(CHECK_VIOLATION, FINALIZE, code, SCHOOL_A);
    }

    @Test
    void finalizingTheExistingCodeInPlaceIsCheckedToo() throws SQLException {
        db.update("UPDATE schools SET code = 'tmp-lower' WHERE id = ?", SCHOOL_A);
        db.assertSqlError(CHECK_VIOLATION,
                "UPDATE schools SET code_finalized_at = '2026-12-18 05:30:00' WHERE id = ?", SCHOOL_A);
        assertEquals(1, db.update(FINALIZE, "GVS-FINAL", SCHOOL_A));
        // A finalized code cannot later be changed into an invalid one at the database level either.
        db.assertSqlError(CHECK_VIOLATION, "UPDATE schools SET code = 'TMP-ABCD2345' WHERE id = ?", SCHOOL_A);
    }

    @ParameterizedTest
    @ValueSource(strings = {"TMP-ABCD2345", "T-SCHOOLCONFIG-LEGACY", "dev-a", "x"})
    void nonFinalizedRowsKeepAnyCode(String code) throws SQLException {
        assertEquals(1, db.update("UPDATE schools SET code = ? WHERE id = ?", code, SCHOOL_A));
    }

    @Test
    void aFinalCodeCollidesWithAnotherSchoolsCodeInAnyCase() throws SQLException {
        db.update("UPDATE schools SET code = 'abc1' WHERE id = ?", SCHOOL_B);
        db.assertSqlError(DUPLICATE_KEY, FINALIZE, "ABC1", SCHOOL_A);
    }

    // --- campuses (V5) ----------------------------------------------------------------------------

    @Test
    void codeIsUniquePerSchoolCaseInsensitivelyButNotAcrossSchools() throws SQLException {
        db.update(CAMPUS, SCHOOL_A, "MAIN", true, "ACTIVE");
        db.assertSqlError(DUPLICATE_KEY, CAMPUS, SCHOOL_A, "MAIN", false, "INACTIVE");
        assertEquals(1, db.update(CAMPUS, SCHOOL_B, "MAIN", true, "ACTIVE"));
    }

    @ParameterizedTest
    @ValueSource(strings = {"main", "-AB", "A", "A_B", "AB ", "ABCDEFGHIJKLMNOPQRSTU"})
    void codeCheckRejectsInvalidCodes(String code) {
        SQLException error = org.junit.jupiter.api.Assertions.assertThrows(SQLException.class,
                () -> db.update(CAMPUS, SCHOOL_A, code, false, "ACTIVE"));
        // Too long fails on the column length (1406) in strict mode, the rest on the CHECK.
        org.junit.jupiter.api.Assertions.assertTrue(error.getErrorCode() == CHECK_VIOLATION
                || error.getErrorCode() == 1406, error.getMessage());
    }

    @Test
    void atMostOneDefaultPerSchool() throws SQLException {
        db.update(CAMPUS, SCHOOL_A, "MAIN", true, "ACTIVE");
        db.assertSqlError(DUPLICATE_KEY, CAMPUS, SCHOOL_A, "NORTH", true, "ACTIVE");
        assertEquals(1, db.update(CAMPUS, SCHOOL_A, "SOUTH", false, "ACTIVE"));
        assertEquals(1, db.update(CAMPUS, SCHOOL_A, "EAST", false, "ACTIVE"));
        assertEquals(1, db.update(CAMPUS, SCHOOL_B, "MAIN", true, "ACTIVE"));
    }

    @Test
    void theDefaultMustBeActive() {
        db.assertSqlError(CHECK_VIOLATION, CAMPUS, SCHOOL_A, "MAIN", true, "INACTIVE");
    }

    @ParameterizedTest
    @ValueSource(strings = {"ACTIVE ", "inactive", "DELETED"})
    void campusStatusCheckIsByteExact(String status) {
        db.assertSqlError(CHECK_VIOLATION, CAMPUS, SCHOOL_A, "MAIN", false, status);
    }

    @Test
    void addressChecks() throws SQLException {
        String insert = "INSERT INTO campuses (school_id, code, name, state_code, pin_code) VALUES (?, ?, 'C', ?, ?)";
        db.assertSqlError(CHECK_VIOLATION, insert, SCHOOL_A, "S1", "ka", null);
        db.assertSqlError(CHECK_VIOLATION, insert, SCHOOL_A, "S2", null, "012345");
        assertEquals(1, db.update(insert, SCHOOL_A, "S3", "KA", "560001"));
    }

    @Test
    void campusNeedsAnExistingSchool() {
        db.assertSqlError(FOREIGN_KEY_VIOLATION, CAMPUS, UNKNOWN_SCHOOL, "MAIN", true, "ACTIVE");
    }

    @Test
    void schoolWithCampusesCannotBeDeleted() throws SQLException {
        db.update(CAMPUS, SCHOOL_A, "MAIN", true, "ACTIVE");
        db.assertSqlError(1451, "DELETE FROM schools WHERE id = ?", SCHOOL_A);
    }
}
