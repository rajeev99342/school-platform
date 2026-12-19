package com.acme.schoolplatform.schoolconfig.domain;

/**
 * {@code SELECT … FOR UPDATE} on the school row, so academic-structure writes of one school (year
 * overlap, the current year, section parents) are serialised until the transaction ends (ADR-030).
 */
public interface SchoolRowLock {

    void lockSchool(Long schoolId);
}
