package com.acme.schoolplatform.schoolconfig.infrastructure.persistence;

import com.acme.schoolplatform.schoolconfig.domain.Subject;
import com.acme.schoolplatform.schoolconfig.domain.SubjectRepository;
import com.acme.schoolplatform.schoolconfig.domain.SubjectStatus;
import com.acme.schoolplatform.shared.api.VersionConflictException;
import io.quarkus.hibernate.orm.panache.PanacheRepositoryBase;
import io.quarkus.panache.common.Parameters;
import io.quarkus.panache.common.Sort;
import jakarta.enterprise.context.ApplicationScoped;
import java.util.List;
import java.util.Optional;

@ApplicationScoped
public class PanacheSubjectRepository implements SubjectRepository, PanacheRepositoryBase<SubjectEntity, Long> {

    private static final Sort ORDER = Sort.ascending("code").and("id");

    @Override
    public List<Subject> list(Long schoolId, SubjectStatus status) {
        List<SubjectEntity> rows = status == null
                ? list("schoolId = :schoolId", ORDER, Parameters.with("schoolId", schoolId))
                : list("schoolId = :schoolId and status = :status", ORDER,
                        Parameters.with("schoolId", schoolId).and("status", status));
        return rows.stream().map(PanacheSubjectRepository::toDomain).toList();
    }

    @Override
    public Optional<Subject> find(Long schoolId, Long subjectId) {
        return entity(schoolId, subjectId).map(PanacheSubjectRepository::toDomain);
    }

    @Override
    public boolean codeExists(Long schoolId, String code) {
        return count("schoolId = ?1 and code = ?2", schoolId, code) > 0;
    }

    @Override
    public Subject insert(Subject subject) {
        SubjectEntity entity = new SubjectEntity();
        entity.schoolId = subject.schoolId();
        entity.code = subject.code();
        copy(subject, entity);
        persist(entity);
        flush();
        return toDomain(entity);
    }

    @Override
    public Subject update(Subject changed) {
        SubjectEntity entity = entity(changed.schoolId(), changed.id()).orElseThrow(VersionConflictException::new);
        if (entity.version != changed.version()) {
            throw new VersionConflictException();
        }
        copy(changed, entity);
        flush();
        return toDomain(entity);
    }

    private Optional<SubjectEntity> entity(Long schoolId, Long id) {
        return find("id = ?1 and schoolId = ?2", id, schoolId).firstResultOptional();
    }

    private static void copy(Subject s, SubjectEntity entity) {
        entity.name = s.name();
        entity.description = s.description();
        entity.status = s.status();
    }

    static Subject toDomain(SubjectEntity e) {
        return new Subject(e.id, e.schoolId, e.code, e.name, e.description, e.status, e.version);
    }
}
