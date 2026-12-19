package com.acme.schoolplatform.schoolconfig.infrastructure.persistence;

import com.acme.schoolplatform.schoolconfig.domain.RegisteredSchool;
import com.acme.schoolplatform.schoolconfig.domain.SchoolProfile;
import com.acme.schoolplatform.schoolconfig.domain.SchoolProfileRepository;
import com.acme.schoolplatform.shared.api.VersionConflictException;
import com.acme.schoolplatform.shared.persistence.PageResult;
import io.quarkus.hibernate.orm.panache.PanacheQuery;
import io.quarkus.hibernate.orm.panache.PanacheRepositoryBase;
import io.quarkus.panache.common.Page;
import io.quarkus.panache.common.Sort;
import jakarta.enterprise.context.ApplicationScoped;
import java.time.Instant;
import java.util.List;
import java.util.Optional;

@ApplicationScoped
public class PanacheSchoolProfileRepository
        implements SchoolProfileRepository, PanacheRepositoryBase<SchoolEntity, Long> {

    private static final Sort BY_NAME = Sort.ascending("name").and("id");

    /** One UPDATE writes the code, its finalization instant and the version (ADR-029). */
    private static final String FINALIZE_CODE = "UPDATE SchoolEntity s SET s.code = :code,"
            + " s.codeFinalizedAt = :finalizedAt, s.version = s.version + 1"
            + " WHERE s.id = :id AND s.version = :version AND s.codeFinalizedAt IS NULL";

    /** A current (locking) read, so it sees a finalization committed after this transaction began. */
    private static final String CODE_FINALIZED_FOR_UPDATE =
            "SELECT code_finalized_at IS NOT NULL FROM schools WHERE id = ?1 FOR UPDATE";

    @Override
    public Optional<SchoolProfile> find(Long schoolId) {
        return findByIdOptional(schoolId).map(PanacheSchoolProfileRepository::toDomain);
    }

    @Override
    public Optional<RegisteredSchool> findRegistered(Long schoolId) {
        return findByIdOptional(schoolId).map(PanacheSchoolProfileRepository::toRegistered);
    }

    @Override
    public PageResult<RegisteredSchool> page(String status, int page, int size) {
        PanacheQuery<SchoolEntity> query = status == null ? findAll(BY_NAME) : find("status", BY_NAME, status);
        long total = query.count();
        return new PageResult<>(query.page(Page.of(page, size)).list().stream()
                .map(PanacheSchoolProfileRepository::toRegistered).toList(), page, size, total);
    }

    @Override
    public boolean existsByCode(String code) {
        return count("code", code) > 0;
    }

    @Override
    public boolean existsByCodeOtherThan(String code, Long schoolId) {
        return count("code = ?1 AND id <> ?2", code, schoolId) > 0;
    }

    @Override
    public Optional<SchoolProfile> finalizeCode(Long schoolId, long expectedVersion, String code,
            Instant finalizedAt) {
        // A concurrent finalization of the same code by another school fails here on uq_schools_code.
        int updated = getEntityManager().createQuery(FINALIZE_CODE).setParameter("code", code)
                .setParameter("finalizedAt", finalizedAt).setParameter("id", schoolId)
                .setParameter("version", expectedVersion).executeUpdate();
        if (updated == 0) {
            return Optional.empty();
        }
        SchoolEntity entity = findById(schoolId);
        // The bulk update bypassed the persistence context: reload the managed row.
        getEntityManager().refresh(entity);
        return Optional.of(toDomain(entity));
    }

    @Override
    public boolean isCodeFinalizedForUpdate(Long schoolId) {
        List<?> rows = getEntityManager().createNativeQuery(CODE_FINALIZED_FOR_UPDATE).setParameter(1, schoolId)
                .getResultList();
        return !rows.isEmpty() && rows.get(0) instanceof Number n && n.intValue() == 1;
    }

    @Override
    public RegisteredSchool insert(SchoolProfile school) {
        SchoolEntity entity = new SchoolEntity();
        entity.code = school.code();
        entity.defaultLanguage = school.defaultLanguage();
        entity.status = school.status();
        copy(school, entity);
        persist(entity);
        // A concurrent insert of the same code fails here on uq_schools_code (409 DUPLICATE_CODE).
        flush();
        // created_at is database-managed.
        getEntityManager().refresh(entity);
        return toRegistered(entity);
    }

    @Override
    public SchoolProfile update(SchoolProfile changed) {
        SchoolEntity entity = findByIdOptional(changed.id()).orElseThrow(VersionConflictException::new);
        if (entity.version != changed.version()) {
            throw new VersionConflictException();
        }
        copy(changed, entity);
        entity.status = changed.status();
        // A concurrent commit since the read above fails here with OptimisticLockException (409).
        flush();
        return toDomain(entity);
    }

    private static void copy(SchoolProfile p, SchoolEntity entity) {
        entity.name = p.name();
        entity.shortName = p.shortName();
        entity.board = p.board();
        entity.managementType = p.managementType();
        entity.affiliationNumber = p.affiliationNumber();
        entity.udiseCode = p.udiseCode();
        entity.establishedYear = p.establishedYear();
        entity.mediumOfInstruction = p.mediumOfInstruction();
        entity.contactPhoneE164 = p.contactPhone();
        entity.contactEmail = p.contactEmail();
        entity.websiteUrl = p.website();
        entity.timezone = p.timezone();
    }

    static SchoolProfile toDomain(SchoolEntity e) {
        return new SchoolProfile(e.id, e.code, e.codeFinalizedAt, e.name, e.shortName, e.board, e.managementType,
                e.affiliationNumber, e.udiseCode, e.establishedYear, e.mediumOfInstruction, e.contactPhoneE164,
                e.contactEmail, e.websiteUrl, e.timezone, e.defaultLanguage, e.status, e.version);
    }

    static RegisteredSchool toRegistered(SchoolEntity e) {
        return new RegisteredSchool(toDomain(e), e.createdAt);
    }
}
