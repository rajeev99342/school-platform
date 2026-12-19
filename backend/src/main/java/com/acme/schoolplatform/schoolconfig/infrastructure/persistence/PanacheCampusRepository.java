package com.acme.schoolplatform.schoolconfig.infrastructure.persistence;

import com.acme.schoolplatform.schoolconfig.domain.Campus;
import com.acme.schoolplatform.schoolconfig.domain.CampusRepository;
import com.acme.schoolplatform.schoolconfig.domain.CampusStatus;
import com.acme.schoolplatform.schoolconfig.domain.PostalAddress;
import com.acme.schoolplatform.shared.api.VersionConflictException;
import com.acme.schoolplatform.shared.persistence.PageResult;
import io.quarkus.hibernate.orm.panache.PanacheQuery;
import io.quarkus.hibernate.orm.panache.PanacheRepositoryBase;
import io.quarkus.panache.common.Page;
import io.quarkus.panache.common.Parameters;
import io.quarkus.panache.common.Sort;
import jakarta.enterprise.context.ApplicationScoped;
import java.util.Collection;
import java.util.Map;
import java.util.Optional;
import java.util.function.Function;
import java.util.stream.Collectors;

@ApplicationScoped
public class PanacheCampusRepository implements CampusRepository, PanacheRepositoryBase<CampusEntity, Long> {

    /** The school row lock that serialises campus writes of one school (ADR-027). */
    static final String LOCK_SCHOOL = "SELECT id FROM schools WHERE id = ?1 FOR UPDATE";

    private static final Sort ORDER = Sort.descending("isDefault").and("code").and("id");

    @Override
    public PageResult<Campus> list(Long schoolId, CampusStatus status, int page, int size) {
        PanacheQuery<CampusEntity> query = status == null
                ? find("schoolId = :schoolId", ORDER, Parameters.with("schoolId", schoolId))
                : find("schoolId = :schoolId and status = :status", ORDER,
                        Parameters.with("schoolId", schoolId).and("status", status));
        long total = query.count();
        return new PageResult<>(query.page(Page.of(page, size)).list().stream()
                .map(PanacheCampusRepository::toDomain).toList(), page, size, total);
    }

    @Override
    public Optional<Campus> find(Long schoolId, Long campusId) {
        return entity(schoolId, campusId).map(PanacheCampusRepository::toDomain);
    }

    @Override
    public boolean codeExists(Long schoolId, String code) {
        // The column collation (utf8mb4_0900_ai_ci) compares case-insensitively, like the unique key.
        return count("schoolId = ?1 and code = ?2", schoolId, code) > 0;
    }

    @Override
    public long count(Long schoolId) {
        return count("schoolId", schoolId);
    }

    @Override
    public long countActive(Long schoolId) {
        return count("schoolId = ?1 and status = ?2", schoolId, CampusStatus.ACTIVE);
    }

    @Override
    public Optional<Campus> findDefault(Long schoolId) {
        return find("schoolId = ?1 and isDefault = true", schoolId).firstResultOptional()
                .map(PanacheCampusRepository::toDomain);
    }

    @Override
    public Map<Long, Campus> findDefaults(Collection<Long> schoolIds) {
        if (schoolIds.isEmpty()) {
            return Map.of();
        }
        return list("schoolId in ?1 and isDefault = true", schoolIds).stream()
                .map(PanacheCampusRepository::toDomain)
                .collect(Collectors.toMap(Campus::schoolId, Function.identity()));
    }

    @Override
    public void lockSchool(Long schoolId) {
        getEntityManager().createNativeQuery(LOCK_SCHOOL).setParameter(1, schoolId).getResultList();
    }

    @Override
    public Campus insert(Campus campus) {
        CampusEntity entity = new CampusEntity();
        entity.schoolId = campus.schoolId();
        entity.code = campus.code();
        copy(campus, entity);
        persist(entity);
        // A concurrent insert of the same code fails here on uq_campuses_school_code (409 DUPLICATE_CODE).
        flush();
        return toDomain(entity);
    }

    @Override
    public Campus update(Campus changed) {
        CampusEntity entity = entity(changed.schoolId(), changed.id()).orElseThrow(VersionConflictException::new);
        if (entity.version != changed.version()) {
            throw new VersionConflictException();
        }
        copy(changed, entity);
        flush();
        return toDomain(entity);
    }

    private Optional<CampusEntity> entity(Long schoolId, Long campusId) {
        return find("id = ?1 and schoolId = ?2", campusId, schoolId).firstResultOptional();
    }

    private static void copy(Campus campus, CampusEntity entity) {
        entity.name = campus.name();
        entity.isDefault = campus.isDefault();
        entity.status = campus.status();
        PostalAddress a = campus.address();
        entity.addressLine1 = a.line1();
        entity.addressLine2 = a.line2();
        entity.city = a.city();
        entity.district = a.district();
        entity.stateCode = a.state();
        entity.pinCode = a.pinCode();
        entity.mapUrl = a.mapUrl();
    }

    static Campus toDomain(CampusEntity e) {
        return new Campus(e.id, e.schoolId, e.code, e.name,
                new PostalAddress(e.addressLine1, e.addressLine2, e.city, e.district, e.stateCode, e.pinCode,
                        e.mapUrl),
                e.isDefault, e.status, e.version);
    }
}
