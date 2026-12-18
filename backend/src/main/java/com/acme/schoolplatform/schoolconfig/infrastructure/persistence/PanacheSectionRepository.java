package com.acme.schoolplatform.schoolconfig.infrastructure.persistence;

import com.acme.schoolplatform.schoolconfig.domain.Section;
import com.acme.schoolplatform.schoolconfig.domain.SectionRepository;
import com.acme.schoolplatform.schoolconfig.domain.SectionStatus;
import com.acme.schoolplatform.shared.api.VersionConflictException;
import io.quarkus.hibernate.orm.panache.PanacheRepositoryBase;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.persistence.TypedQuery;
import java.util.List;
import java.util.Optional;

@ApplicationScoped
public class PanacheSectionRepository implements SectionRepository, PanacheRepositoryBase<SectionEntity, Long> {

    @Override
    public List<Section> list(Long schoolId, Long academicYearId, Long gradeLevelId, SectionStatus status) {
        StringBuilder hql = new StringBuilder("select s from SectionEntity s, GradeLevelEntity g"
                + " where g.schoolId = s.schoolId and g.id = s.gradeLevelId"
                + " and s.schoolId = :schoolId and s.academicYearId = :yearId");
        if (gradeLevelId != null) {
            hql.append(" and s.gradeLevelId = :gradeLevelId");
        }
        if (status != null) {
            hql.append(" and s.status = :status");
        }
        hql.append(" order by g.displayOrder, s.name, s.id");
        TypedQuery<SectionEntity> query = getEntityManager().createQuery(hql.toString(), SectionEntity.class)
                .setParameter("schoolId", schoolId).setParameter("yearId", academicYearId);
        if (gradeLevelId != null) {
            query.setParameter("gradeLevelId", gradeLevelId);
        }
        if (status != null) {
            query.setParameter("status", status);
        }
        return query.setMaxResults(MAX_LIST).getResultList().stream().map(PanacheSectionRepository::toDomain)
                .toList();
    }

    @Override
    public Optional<Section> find(Long schoolId, Long sectionId) {
        return entity(schoolId, sectionId).map(PanacheSectionRepository::toDomain);
    }

    @Override
    public boolean nameExists(Long schoolId, Long academicYearId, Long gradeLevelId, String name,
            Long exceptSectionId) {
        return count("schoolId = ?1 and academicYearId = ?2 and gradeLevelId = ?3 and name = ?4 and id <> ?5",
                schoolId, academicYearId, gradeLevelId, name, exceptSectionId == null ? -1L : exceptSectionId) > 0;
    }

    @Override
    public Section insert(Section section) {
        SectionEntity entity = new SectionEntity();
        entity.schoolId = section.schoolId();
        entity.academicYearId = section.academicYearId();
        entity.gradeLevelId = section.gradeLevelId();
        copy(section, entity);
        persist(entity);
        flush();
        return toDomain(entity);
    }

    @Override
    public Section update(Section changed) {
        SectionEntity entity = entity(changed.schoolId(), changed.id()).orElseThrow(VersionConflictException::new);
        if (entity.version != changed.version()) {
            throw new VersionConflictException();
        }
        copy(changed, entity);
        flush();
        return toDomain(entity);
    }

    private Optional<SectionEntity> entity(Long schoolId, Long id) {
        return find("id = ?1 and schoolId = ?2", id, schoolId).firstResultOptional();
    }

    private static void copy(Section s, SectionEntity entity) {
        entity.campusId = s.campusId();
        entity.name = s.name();
        entity.capacity = s.capacity();
        entity.status = s.status();
    }

    static Section toDomain(SectionEntity e) {
        return new Section(e.id, e.schoolId, e.academicYearId, e.gradeLevelId, e.campusId, e.name, e.capacity,
                e.status, e.version);
    }
}
