package com.acme.schoolplatform.schoolconfig.infrastructure.persistence;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertThrows;

import com.acme.schoolplatform.schoolconfig.domain.Campus;
import com.acme.schoolplatform.schoolconfig.domain.CampusRepository;
import com.acme.schoolplatform.schoolconfig.domain.CampusStatus;
import com.acme.schoolplatform.schoolconfig.domain.PostalAddress;
import com.acme.schoolplatform.schoolconfig.domain.SchoolBoard;
import com.acme.schoolplatform.schoolconfig.domain.SchoolProfile;
import com.acme.schoolplatform.schoolconfig.domain.SchoolProfileRepository;
import com.acme.schoolplatform.shared.api.PersistenceExceptionMapper;
import com.acme.schoolplatform.shared.api.Problem;
import com.acme.schoolplatform.testsupport.TenantRows;
import io.quarkus.narayana.jta.QuarkusTransaction;
import io.quarkus.test.junit.QuarkusTest;
import jakarta.inject.Inject;
import jakarta.persistence.EntityManager;
import java.sql.SQLException;
import java.util.List;
import javax.sql.DataSource;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

/**
 * ADR-027: races that slip past the application checks fail in the database and still map to the
 * contract's 409s, not 500. The failures are produced for real on MySQL, bypassing the use cases.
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
                        "Race School", null, SchoolBoard.CBSE, null, null, null, null, null, null, null, null,
                        "Asia/Kolkata", "en", "ACTIVE", 0))));
        Problem problem = PersistenceExceptionMapper.map(error);
        assertEquals(409, problem.status());
        assertEquals("DUPLICATE_CODE", problem.code());
        assertEquals("code", problem.fieldErrors().get(0).field());
        assertEquals(before, db.count("SELECT COUNT(*) FROM schools"));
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
}
