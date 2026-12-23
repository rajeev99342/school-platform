package com.acme.schoolplatform.schoolconfig.infrastructure.persistence;

import com.acme.schoolplatform.schoolconfig.domain.AcademicYear;
import com.acme.schoolplatform.schoolconfig.domain.AcademicYearRepository;
import com.acme.schoolplatform.schoolconfig.domain.AcademicYearStatus;
import com.acme.schoolplatform.shared.api.VersionConflictException;
import com.acme.schoolplatform.shared.persistence.PageResult;
import io.quarkus.hibernate.orm.panache.PanacheQuery;
import io.quarkus.hibernate.orm.panache.PanacheRepositoryBase;
import io.quarkus.panache.common.Page;
import io.quarkus.panache.common.Parameters;
import io.quarkus.panache.common.Sort;
import jakarta.enterprise.context.ApplicationScoped;
import java.time.LocalDate;
import java.util.Optional;

@ApplicationScoped
public class PanacheAcademicYearRepository
        implements AcademicYearRepository, PanacheRepositoryBase<AcademicYearEntity, Long> {

    private static final Sort ORDER = Sort.descending("startsOn").and("id", Sort.Direction.Descending);

    @Override
    public PageResult<AcademicYear> list(Long schoolId, AcademicYearStatus status, int page, int size) {
        PanacheQuery<AcademicYearEntity> query = status == null
                ? find("schoolId = :schoolId", ORDER, Parameters.with("schoolId", schoolId))
                : find("schoolId = :schoolId and status = :status", ORDER,
                        Parameters.with("schoolId", schoolId).and("status", status));
        long total = query.count();
        return new PageResult<>(query.page(Page.of(page, size)).list().stream()
                .map(PanacheAcademicYearRepository::toDomain).toList(), page, size, total);
    }

    @Override
    public Optional<AcademicYear> find(Long schoolId, Long yearId) {
        return entity(schoolId, yearId).map(PanacheAcademicYearRepository::toDomain);
    }

    @Override
    public Optional<AcademicYear> findCurrent(Long schoolId) {
        return find("schoolId = ?1 and isCurrent = true", schoolId).firstResultOptional()
                .map(PanacheAcademicYearRepository::toDomain);
    }

    @Override
    public boolean nameExists(Long schoolId, String name, Long exceptYearId) {
        // The column collation (utf8mb4_0900_ai_ci) compares case-insensitively, like the unique key.
        return count("schoolId = ?1 and name = ?2 and id <> ?3", schoolId, name, except(exceptYearId)) > 0;
    }

    @Override
    public boolean overlaps(Long schoolId, LocalDate startsOn, LocalDate endsOn, Long exceptYearId) {
        return count("schoolId = ?1 and status <> ?2 and id <> ?3 and startsOn <= ?4 and endsOn >= ?5", schoolId,
                AcademicYearStatus.ARCHIVED, except(exceptYearId), endsOn, startsOn) > 0;
    }

    @Override
    public AcademicYear insert(AcademicYear year) {
        AcademicYearEntity entity = new AcademicYearEntity();
        entity.schoolId = year.schoolId();
        copy(year, entity);
        persist(entity);
        flush();
        return toDomain(entity);
    }

    @Override
    public AcademicYear update(AcademicYear changed) {
        AcademicYearEntity entity = entity(changed.schoolId(), changed.id()).orElseThrow(VersionConflictException::new);
        if (entity.version != changed.version()) {
            throw new VersionConflictException();
        }
        copy(changed, entity);
        flush();
        return toDomain(entity);
    }

    private Optional<AcademicYearEntity> entity(Long schoolId, Long yearId) {
        return find("id = ?1 and schoolId = ?2", yearId, schoolId).firstResultOptional();
    }

    private static long except(Long id) {
        return id == null ? -1L : id;
    }

    private static void copy(AcademicYear year, AcademicYearEntity entity) {
        entity.name = year.name();
        entity.startsOn = year.startsOn();
        entity.endsOn = year.endsOn();
        entity.isCurrent = year.isCurrent();
        entity.status = year.status();
    }

    static AcademicYear toDomain(AcademicYearEntity e) {
        return new AcademicYear(e.id, e.schoolId, e.name, e.startsOn, e.endsOn, e.isCurrent, e.status, e.version);
    }
}
