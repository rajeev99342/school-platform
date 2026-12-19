package com.acme.schoolplatform.shared.api;

import com.fasterxml.jackson.databind.ObjectMapper;
import jakarta.persistence.OptimisticLockException;
import jakarta.persistence.PersistenceException;
import jakarta.ws.rs.core.Response;
import jakarta.ws.rs.ext.ExceptionMapper;
import jakarta.ws.rs.ext.Provider;
import java.sql.SQLException;
import java.util.Locale;
import java.util.Map;
import java.util.Optional;
import org.hibernate.StaleStateException;
import org.hibernate.exception.ConstraintViolationException;
import org.jboss.logging.Logger;

/**
 * Persistence failures that are expected outcomes of a race become contract problems (ADR-027):
 * <ul>
 * <li>an optimistic-lock failure ({@code @Version} mismatch) is 409 {@code VERSION_CONFLICT};</li>
 * <li>a violation of a named unique key listed in {@link #UNIQUE_KEYS} is mapped to its problem
 * (for example a concurrent duplicate campus code is 409 {@code DUPLICATE_CODE}).</li>
 * </ul>
 * Anything else is a 500 problem without detail. Database messages are never returned or logged,
 * because a duplicate-key message quotes the duplicated value.
 */
@Provider
public class PersistenceExceptionMapper implements ExceptionMapper<PersistenceException> {

    private static final Logger LOG = Logger.getLogger(PersistenceExceptionMapper.class);

    /** Named unique keys whose violation is an expected race outcome, by lower-case key name. */
    static final Map<String, UniqueKeyProblem> UNIQUE_KEYS = Map.of(
            "uq_campuses_school_code", UniqueKeyProblem.duplicateCode("code"),
            // A temporary school code collision that slipped past the existence check (ADR-028).
            "uq_schools_code", UniqueKeyProblem.duplicateCode("code"),
            "uq_campuses_one_default_per_school", UniqueKeyProblem.stateConflict("CAMPUS_STATE_CONFLICT",
                    "Another campus became the default at the same time. Reload and try again."),
            // M2-02 (ADR-030): races that slip past the checks made under the school row lock.
            "uq_academic_years_school_name", UniqueKeyProblem.duplicateName("name"),
            "uq_sections_school_year_grade_name", UniqueKeyProblem.duplicateName("name"),
            "uq_grade_levels_school_code", UniqueKeyProblem.duplicateCode("code"),
            "uq_subjects_school_code", UniqueKeyProblem.duplicateCode("code"),
            "uq_grade_levels_school_order", new UniqueKeyProblem(new DuplicateDisplayOrderException().toProblem()),
            "uq_academic_years_one_current_per_school", UniqueKeyProblem.stateConflict("ACADEMIC_YEAR_STATE_CONFLICT",
                    "Another academic year became the current year at the same time. Reload and try again."));

    private final ObjectMapper objectMapper;

    public PersistenceExceptionMapper(ObjectMapper objectMapper) {
        this.objectMapper = objectMapper;
    }

    @Override
    public Response toResponse(PersistenceException exception) {
        return ProblemResponses.of(objectMapper, map(exception));
    }

    /** The contract problem for a persistence failure. */
    public static Problem map(Throwable exception) {
        for (Throwable t = exception; t != null; t = t.getCause()) {
            if (t instanceof OptimisticLockException || t instanceof StaleStateException) {
                return new VersionConflictException().toProblem();
            }
            if (t instanceof ConstraintViolationException violation) {
                Optional<UniqueKeyProblem> known = uniqueKey(violation);
                if (known.isPresent()) {
                    return known.get().problem();
                }
            }
            if (t.getCause() == t) {
                break;
            }
        }
        SQLException sql = sqlException(exception);
        LOG.errorf("Unmapped persistence failure: %s (SQL state %s, error code %s)",
                exception.getClass().getName(), sql == null ? "-" : sql.getSQLState(),
                sql == null ? "-" : sql.getErrorCode());
        return new Problem(ApiProblemExceptionMapper.TYPE, "Internal Server Error", 500, null, null, null, null);
    }

    static Optional<UniqueKeyProblem> uniqueKey(ConstraintViolationException violation) {
        if (violation.getKind() != ConstraintViolationException.ConstraintKind.UNIQUE
                && (violation.getSQLException() == null || violation.getSQLException().getErrorCode() != 1062)) {
            return Optional.empty();
        }
        String name = violation.getConstraintName();
        if (name == null) {
            return Optional.empty();
        }
        // MySQL 8 reports the key as "table.key"; Hibernate may keep the prefix.
        String key = name.substring(name.lastIndexOf('.') + 1).replace("`", "").toLowerCase(Locale.ROOT);
        return Optional.ofNullable(UNIQUE_KEYS.get(key));
    }

    private static SQLException sqlException(Throwable exception) {
        for (Throwable t = exception; t != null; t = t.getCause()) {
            if (t instanceof SQLException sql) {
                return sql;
            }
            if (t.getCause() == t) {
                break;
            }
        }
        return null;
    }

    record UniqueKeyProblem(Problem problem) {

        static UniqueKeyProblem duplicateCode(String field) {
            return new UniqueKeyProblem(new DuplicateCodeException(field).toProblem());
        }

        static UniqueKeyProblem duplicateName(String field) {
            return new UniqueKeyProblem(new DuplicateNameException(field).toProblem());
        }

        static UniqueKeyProblem stateConflict(String code, String detail) {
            return new UniqueKeyProblem(new StateConflictException(code, detail).toProblem());
        }
    }
}
