package com.acme.schoolplatform.schoolconfig.infrastructure.persistence;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import com.acme.schoolplatform.schoolconfig.domain.AcademicYear;
import com.acme.schoolplatform.schoolconfig.domain.AcademicYearRepository;
import com.acme.schoolplatform.schoolconfig.domain.AcademicYearStatus;
import com.acme.schoolplatform.schoolconfig.domain.Campus;
import com.acme.schoolplatform.schoolconfig.domain.CampusRepository;
import com.acme.schoolplatform.schoolconfig.domain.CampusStatus;
import com.acme.schoolplatform.schoolconfig.domain.GradeLevel;
import com.acme.schoolplatform.schoolconfig.domain.GradeLevelRepository;
import com.acme.schoolplatform.schoolconfig.domain.GradeLevelStatus;
import com.acme.schoolplatform.schoolconfig.domain.PostalAddress;
import com.acme.schoolplatform.schoolconfig.domain.SchoolBoard;
import com.acme.schoolplatform.schoolconfig.domain.SchoolProfile;
import com.acme.schoolplatform.schoolconfig.domain.SchoolProfileRepository;
import com.acme.schoolplatform.schoolconfig.domain.Section;
import com.acme.schoolplatform.schoolconfig.domain.SectionRepository;
import com.acme.schoolplatform.schoolconfig.domain.SectionStatus;
import com.acme.schoolplatform.schoolconfig.domain.Subject;
import com.acme.schoolplatform.schoolconfig.domain.SubjectRepository;
import com.acme.schoolplatform.schoolconfig.domain.SubjectStatus;
import com.acme.schoolplatform.shared.api.PersistenceExceptionMapper;
import com.acme.schoolplatform.shared.api.Problem;
import com.acme.schoolplatform.testsupport.TenantRows;
import io.quarkus.narayana.jta.QuarkusTransaction;
import io.quarkus.test.junit.QuarkusTest;
import jakarta.inject.Inject;
import jakarta.persistence.EntityManager;
import java.sql.SQLException;
import java.time.Instant;
import java.time.LocalDate;
import java.util.List;
import javax.sql.DataSource;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

/**
 * ADR-027: races that slip past the application checks fail in the database and still map to the
 * contract's 409s, not 500 (ADR-029: also the school code finalization). The failures are produced
 * for real on MySQL, bypassing the use cases.
 */
@QuarkusTest
class PersistenceRaceMappingTest {

    @Inject
    DataSource dataSource;

    @Inject
    CampusRepository campuses;

    @Inject
    EntityManager entityManager;

    @Inject
    SchoolProfileRepository schools;

    @Inject
    AcademicYearRepository years;

    @Inject
    GradeLevelRepository grades;

    @Inject
    SectionRepository sections;

    @Inject
    SubjectRepository subjects;

    private TenantRows db;

    @BeforeEach
    void setUp() {
        db = new TenantRows(dataSource);
    }

    @AfterEach
    void tearDown() throws SQLException {
        db.cleanUp();
    }

    @Test
    void duplicateCodeInsertMapsToDuplicateCode() throws SQLException {
        Long school = Long.valueOf(db.school("ACTIVE"));
        db.campus(school.toString(), "MAIN", true, "ACTIVE");
        // Lower case collides too: the unique key uses the case-insensitive table collation.
        RuntimeException error = assertThrows(RuntimeException.class, () -> QuarkusTransaction.requiringNew()
                .run(() -> campuses.insert(new Campus(null, school, "MAIN", "Again", PostalAddress.EMPTY, false,
                        CampusStatus.ACTIVE, 0))));
        Problem problem = PersistenceExceptionMapper.map(error);
        assertEquals(409, problem.status());
        assertEquals("DUPLICATE_CODE", problem.code());
        assertEquals("code", problem.fieldErrors().get(0).field());
        assertEquals(1, db.count("SELECT COUNT(*) FROM campuses WHERE school_id = ?", school));
    }

    @Test
    void duplicateSchoolCodeInsertMapsToDuplicateCode() throws SQLException {
        // ADR-028: a temporary code taken by a concurrent create between the check and the insert.
        String existing = db.school("ACTIVE");
        String code = db.value("SELECT code FROM schools WHERE id = ?", existing);
        long before = db.count("SELECT COUNT(*) FROM schools");
        RuntimeException error = assertThrows(RuntimeException.class, () -> QuarkusTransaction.requiringNew()
                .run(() -> schools.insert(new SchoolProfile(null, code.toLowerCase(java.util.Locale.ROOT),
                        null, "Race School", null, SchoolBoard.CBSE, null, null, null, null, null, null, null, null,
                        "Asia/Kolkata", "en", "ACTIVE", 0))));
        Problem problem = PersistenceExceptionMapper.map(error);
        assertEquals(409, problem.status());
        assertEquals("DUPLICATE_CODE", problem.code());
        assertEquals("code", problem.fieldErrors().get(0).field());
        assertEquals(before, db.count("SELECT COUNT(*) FROM schools"));
    }

    @Test
    void finalizingACodeTakenConcurrentlyMapsToDuplicateCode() throws SQLException {
        // ADR-029: another school took the code (in another letter case) after the pre-check.
        Long school = Long.valueOf(db.school("ACTIVE"));
        String other = db.school("ACTIVE");
        db.update("UPDATE schools SET code = 'race-final-1' WHERE id = ?", other);
        RuntimeException error = assertThrows(RuntimeException.class, () -> QuarkusTransaction.requiringNew()
                .run(() -> schools.finalizeCode(school, 0, "RACE-FINAL-1", Instant.parse("2026-12-18T05:30:00Z"))));
        Problem problem = PersistenceExceptionMapper.map(error);
        assertEquals(409, problem.status());
        assertEquals("DUPLICATE_CODE", problem.code());
        assertEquals("code", problem.fieldErrors().get(0).field());
        assertNull(db.value("SELECT code_finalized_at FROM schools WHERE id = ?", school));
        assertEquals("0", db.value("SELECT version FROM schools WHERE id = ?", school));
    }

    @Test
    void finalizeCodeWritesCodeInstantAndVersionTogetherOnlyOnce() throws SQLException {
        Long school = Long.valueOf(db.school("ACTIVE"));
        Instant at = Instant.parse("2026-12-18T05:30:00.123456Z");
        // A stale version matches no row and changes nothing.
        assertTrue(QuarkusTransaction.requiringNew().call(() -> schools.finalizeCode(school, 5, "RACE-ONCE", at))
                .isEmpty());
        assertFalse(QuarkusTransaction.requiringNew().call(() -> schools.isCodeFinalizedForUpdate(school)));

        SchoolProfile saved = QuarkusTransaction.requiringNew()
                .call(() -> schools.finalizeCode(school, 0, "RACE-ONCE", at)).orElseThrow();
        assertEquals("RACE-ONCE", saved.code());
        assertEquals(at, saved.codeFinalizedAt());
        assertEquals(1, saved.version());
        assertEquals("RACE-ONCE|2026-12-18 05:30:00.123456|1", db.value(
                "SELECT CONCAT_WS('|', code, code_finalized_at, version) FROM schools WHERE id = ?", school));

        // A second finalization with the current version matches no row: the code is already final.
        assertTrue(QuarkusTransaction.requiringNew().call(() -> schools.finalizeCode(school, 1, "RACE-TWICE", at))
                .isEmpty());
        assertTrue(QuarkusTransaction.requiringNew().call(() -> schools.isCodeFinalizedForUpdate(school)));
        assertEquals("RACE-ONCE", db.value("SELECT code FROM schools WHERE id = ?", school));
    }

    @Test
    void secondDefaultMapsToCampusStateConflict() throws SQLException {
        Long school = Long.valueOf(db.school("ACTIVE"));
        db.campus(school.toString(), "MAIN", true, "ACTIVE");
        RuntimeException error = assertThrows(RuntimeException.class, () -> QuarkusTransaction.requiringNew()
                .run(() -> campuses.insert(new Campus(null, school, "NORTH", "North", PostalAddress.EMPTY, true,
                        CampusStatus.ACTIVE, 0))));
        Problem problem = PersistenceExceptionMapper.map(error);
        assertEquals(409, problem.status());
        assertEquals("CAMPUS_STATE_CONFLICT", problem.code());
        assertNull(problem.fieldErrors());
    }

    @Test
    void concurrentVersionBumpMapsToVersionConflict() throws SQLException {
        Long school = Long.valueOf(db.school("ACTIVE"));
        Long id = Long.valueOf(db.campus(school.toString(), "MAIN", true, "ACTIVE"));
        RuntimeException error = assertThrows(RuntimeException.class, () -> QuarkusTransaction.requiringNew()
                .run(() -> {
                    CampusEntity entity = entityManager.find(CampusEntity.class, id);
                    // Another transaction commits a change after this one read version 0. It runs on its own
                    // thread so its connection is not enlisted in this JTA transaction.
                    concurrently(() -> db.update(
                            "UPDATE campuses SET name = 'Elsewhere', version = version + 1 WHERE id = ?", id));
                    entity.name = "Here";
                    entityManager.flush();
                }));
        Problem problem = PersistenceExceptionMapper.map(error);
        assertEquals(409, problem.status());
        assertEquals("VERSION_CONFLICT", problem.code());
        assertEquals("Elsewhere", db.value("SELECT name FROM campuses WHERE id = ?", id));
    }

    private interface SqlAction {
        void run() throws SQLException;
    }

    private static void concurrently(SqlAction action) {
        Throwable[] failure = new Throwable[1];
        Thread thread = new Thread(() -> {
            try {
                action.run();
            } catch (Throwable t) {
                failure[0] = t;
            }
        });
        thread.start();
        try {
            thread.join(10_000);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            throw new IllegalStateException(e);
        }
        if (failure[0] != null) {
            throw new IllegalStateException(failure[0]);
        }
    }

    @Test
    void unknownPersistenceFailureIsAGeneric500WithoutDetail() {
        Problem problem = PersistenceExceptionMapper.map(new jakarta.persistence.PersistenceException(
                "Duplicate entry '+919800000001' for key 'x'"));
        assertEquals(500, problem.status());
        assertNull(problem.detail());
        assertNull(problem.code());
        assertEquals(List.of(), problem.fieldErrors() == null ? List.of() : problem.fieldErrors());
    }

    // --- M2-02 (ADR-030): races on the academic structure keys ------------------------------------------------

    private static Problem failure(Runnable insert) {
        return PersistenceExceptionMapper.map(assertThrows(RuntimeException.class,
                () -> QuarkusTransaction.requiringNew().run(insert)));
    }

    private static void assertProblem(Problem problem, String code, String field) {
        assertEquals(409, problem.status());
        assertEquals(code, problem.code());
        if (field != null) {
            assertEquals(field, problem.fieldErrors().get(0).field());
        }
    }

    @Test
    void duplicateYearNameAndSecondCurrentYearMapToConflicts() throws SQLException {
        Long school = Long.valueOf(db.school("ACTIVE"));
        db.year(school.toString(), "Y1", "2026-04-01", "2027-03-31", true, "ACTIVE");
        assertProblem(failure(() -> years.insert(new AcademicYear(null, school, "y1", LocalDate.of(2030, 4, 1),
                LocalDate.of(2031, 3, 31), false, AcademicYearStatus.PLANNED, 0))), "DUPLICATE_NAME", "name");
        assertProblem(failure(() -> years.insert(new AcademicYear(null, school, "Y2", LocalDate.of(2030, 4, 1),
                LocalDate.of(2031, 3, 31), true, AcademicYearStatus.ACTIVE, 0))), "ACADEMIC_YEAR_STATE_CONFLICT",
                null);
        assertEquals(1, db.count("SELECT COUNT(*) FROM academic_years WHERE school_id = ?", school));
    }

    @Test
    void duplicateGradeCodeAndOrderMapToConflicts() throws SQLException {
        Long school = Long.valueOf(db.school("ACTIVE"));
        db.grade(school.toString(), "1", 1, "ACTIVE");
        assertProblem(failure(() -> grades.insert(new GradeLevel(null, school, "1", "Again", 2,
                GradeLevelStatus.ACTIVE, 0))), "DUPLICATE_CODE", "code");
        assertProblem(failure(() -> grades.insert(new GradeLevel(null, school, "2", "Second", 1,
                GradeLevelStatus.ACTIVE, 0))), "DUPLICATE_DISPLAY_ORDER", "displayOrder");
        assertEquals(1, db.count("SELECT COUNT(*) FROM grade_levels WHERE school_id = ?", school));
    }

    @Test
    void duplicateSectionNameAndSubjectCodeMapToConflicts() throws SQLException {
        String schoolId = db.school("ACTIVE");
        Long school = Long.valueOf(schoolId);
        String year = db.year(schoolId, "Y1", "2026-04-01", "2027-03-31", false, "PLANNED");
        String grade = db.grade(schoolId, "1", 1, "ACTIVE");
        String campus = db.campus(schoolId, "MAIN", true, "ACTIVE");
        db.section(schoolId, year, grade, campus, "A", "ACTIVE");
        assertProblem(failure(() -> sections.insert(new Section(null, school, Long.valueOf(year),
                Long.valueOf(grade), Long.valueOf(campus), "a", null, SectionStatus.ACTIVE, 0))), "DUPLICATE_NAME",
                "name");
        db.subject(schoolId, "ENG", "ACTIVE");
        assertProblem(failure(() -> subjects.insert(new Subject(null, school, "ENG", "English", null,
                SubjectStatus.ACTIVE, 0))), "DUPLICATE_CODE", "code");
        assertEquals(1, db.count("SELECT COUNT(*) FROM sections WHERE school_id = ?", school));
        assertEquals(1, db.count("SELECT COUNT(*) FROM subjects WHERE school_id = ?", school));
    }
}
