package com.acme.schoolplatform.schoolconfig.infrastructure.persistence;

import com.acme.schoolplatform.schoolconfig.domain.GradeLevel;
import com.acme.schoolplatform.schoolconfig.domain.GradeLevelRepository;
import com.acme.schoolplatform.schoolconfig.domain.GradeLevelStatus;
import com.acme.schoolplatform.shared.api.VersionConflictException;
import io.quarkus.hibernate.orm.panache.PanacheRepositoryBase;
import io.quarkus.panache.common.Parameters;
import io.quarkus.panache.common.Sort;
import jakarta.enterprise.context.ApplicationScoped;
import java.util.List;
import java.util.Optional;

@ApplicationScoped
public class PanacheGradeLevelRepository implements GradeLevelRepository, PanacheRepositoryBase<GradeLevelEntity, Long> {

    private static final Sort ORDER = Sort.ascending("displayOrder").and("id");

    @Override
    public List<GradeLevel> list(Long schoolId, GradeLevelStatus status) {
        List<GradeLevelEntity> rows = status == null
                ? list("schoolId = :schoolId", ORDER, Parameters.with("schoolId", schoolId))
                : list("schoolId = :schoolId and status = :status", ORDER,
                        Parameters.with("schoolId", schoolId).and("status", status));
        return rows.stream().map(PanacheGradeLevelRepository::toDomain).toList();
    }

    @Override
    public Optional<GradeLevel> find(Long schoolId, Long gradeLevelId) {
        return entity(schoolId, gradeLevelId).map(PanacheGradeLevelRepository::toDomain);
    }

    @Override
    public boolean codeExists(Long schoolId, String code) {
        return count("schoolId = ?1 and code = ?2", schoolId, code) > 0;
    }

    @Override
    public boolean displayOrderExists(Long schoolId, int displayOrder, Long exceptGradeLevelId) {
        return count("schoolId = ?1 and displayOrder = ?2 and id <> ?3", schoolId, displayOrder,
                exceptGradeLevelId == null ? -1L : exceptGradeLevelId) > 0;
    }

    @Override
    public GradeLevel insert(GradeLevel gradeLevel) {
        GradeLevelEntity entity = new GradeLevelEntity();
        entity.schoolId = gradeLevel.schoolId();
        entity.code = gradeLevel.code();
        copy(gradeLevel, entity);
        persist(entity);
        flush();
        return toDomain(entity);
    }

    @Override
    public GradeLevel update(GradeLevel changed) {
        GradeLevelEntity entity = entity(changed.schoolId(), changed.id()).orElseThrow(VersionConflictException::new);
        if (entity.version != changed.version()) {
            throw new VersionConflictException();
        }
        copy(changed, entity);
        flush();
        return toDomain(entity);
    }

    private Optional<GradeLevelEntity> entity(Long schoolId, Long id) {
        return find("id = ?1 and schoolId = ?2", id, schoolId).firstResultOptional();
    }

    private static void copy(GradeLevel g, GradeLevelEntity entity) {
        entity.name = g.name();
        entity.displayOrder = g.displayOrder();
        entity.status = g.status();
    }

    static GradeLevel toDomain(GradeLevelEntity e) {
        return new GradeLevel(e.id, e.schoolId, e.code, e.name, e.displayOrder, e.status, e.version);
    }
}
