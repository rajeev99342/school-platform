package com.acme.schoolplatform.schoolconfig.infrastructure.persistence;

import com.acme.schoolplatform.schoolconfig.domain.SchoolProfile;
import com.acme.schoolplatform.schoolconfig.domain.SchoolProfileRepository;
import com.acme.schoolplatform.shared.api.VersionConflictException;
import io.quarkus.hibernate.orm.panache.PanacheRepositoryBase;
import jakarta.enterprise.context.ApplicationScoped;
import java.util.Optional;

@ApplicationScoped
public class PanacheSchoolProfileRepository
        implements SchoolProfileRepository, PanacheRepositoryBase<SchoolEntity, Long> {

    @Override
    public Optional<SchoolProfile> find(Long schoolId) {
        return findByIdOptional(schoolId).map(PanacheSchoolProfileRepository::toDomain);
    }

    @Override
    public SchoolProfile update(SchoolProfile changed) {
        SchoolEntity entity = findByIdOptional(changed.id()).orElseThrow(VersionConflictException::new);
        if (entity.version != changed.version()) {
            throw new VersionConflictException();
        }
        entity.name = changed.name();
        entity.shortName = changed.shortName();
        entity.board = changed.board();
        entity.managementType = changed.managementType();
        entity.affiliationNumber = changed.affiliationNumber();
        entity.udiseCode = changed.udiseCode();
        entity.establishedYear = changed.establishedYear();
        entity.mediumOfInstruction = changed.mediumOfInstruction();
        entity.contactPhoneE164 = changed.contactPhone();
        entity.contactEmail = changed.contactEmail();
        entity.websiteUrl = changed.website();
        entity.timezone = changed.timezone();
        // A concurrent commit since the read above fails here with OptimisticLockException (409).
        flush();
        return toDomain(entity);
    }

    static SchoolProfile toDomain(SchoolEntity e) {
        return new SchoolProfile(e.id, e.code, e.name, e.shortName, e.board, e.managementType, e.affiliationNumber,
                e.udiseCode, e.establishedYear, e.mediumOfInstruction, e.contactPhoneE164, e.contactEmail,
                e.websiteUrl, e.timezone, e.defaultLanguage, e.status, e.version);
    }
}
