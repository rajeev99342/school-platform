package com.acme.schoolplatform.schoolconfig.infrastructure.persistence;

import com.acme.schoolplatform.schoolconfig.domain.SchoolRowLock;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.persistence.EntityManager;

@ApplicationScoped
public class PanacheSchoolRowLock implements SchoolRowLock {

    private final EntityManager entityManager;

    public PanacheSchoolRowLock(EntityManager entityManager) {
        this.entityManager = entityManager;
    }

    @Override
    public void lockSchool(Long schoolId) {
        entityManager.createNativeQuery(PanacheCampusRepository.LOCK_SCHOOL).setParameter(1, schoolId)
                .getResultList();
    }
}
