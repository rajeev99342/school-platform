package com.acme.schoolplatform.schoolconfig.application;

import com.acme.schoolplatform.auditprivacy.application.AuditRecorder;
import com.acme.schoolplatform.schoolconfig.domain.AcademicYear;
import com.acme.schoolplatform.schoolconfig.domain.AcademicYearRepository;
import com.acme.schoolplatform.schoolconfig.domain.AcademicYearStatus;
import com.acme.schoolplatform.schoolconfig.domain.SchoolConfigAuditActions;
import com.acme.schoolplatform.schoolconfig.domain.SchoolRowLock;
import com.acme.schoolplatform.shared.api.DuplicateNameException;
import com.acme.schoolplatform.shared.api.FieldError;
import com.acme.schoolplatform.shared.api.ResourceNotFoundException;
import com.acme.schoolplatform.shared.api.StateConflictException;
import com.acme.schoolplatform.shared.api.VersionConflictException;
import com.acme.schoolplatform.shared.auth.CurrentSchool;
import com.acme.schoolplatform.shared.auth.Permission;
import com.acme.schoolplatform.shared.auth.SchoolAccess;
import com.acme.schoolplatform.shared.persistence.PageResult;
import com.acme.schoolplatform.shared.validation.FieldErrors;
import com.acme.schoolplatform.shared.validation.PatchField;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.transaction.Transactional;
import java.time.LocalDate;
import java.util.List;
import java.util.Map;
import java.util.Optional;

/**
 * Academic year use cases (ADR-030). Reads need ACADEMIC_STRUCTURE_READ, writes
 * ACADEMIC_STRUCTURE_MANAGE (checked first). Writes run under the school row lock, in the order:
 * input rules (400), 404 for an id outside the school (same body as a missing id), version
 * (409 VERSION_CONFLICT), state rules, then uniqueness and overlap. Every change writes exactly one
 * audit row in the same transaction; a patch that changes nothing returns the year unchanged
 * without one.
 */
@ApplicationScoped
public class ManageAcademicYears {

    public record ListQuery(Optional<String> status, int page, int size, List<FieldError> inputErrors) {
    }

    public record CreateCommand(Optional<String> name, Optional<String> startsOn, Optional<String> endsOn,
            List<FieldError> inputErrors) {
    }

    /** {@code yearId} is null when the path id is malformed (404 after the permission check). */
    public record UpdateCommand(Long yearId, Optional<Long> version, PatchField<String> name,
            PatchField<String> startsOn, PatchField<String> endsOn, List<FieldError> inputErrors) {
    }

    /** Set current and archive. */
    public record VersionedCommand(Long yearId, Optional<Long> version, List<FieldError> inputErrors) {
    }

    private final CurrentSchool currentSchool;
    private final AcademicYearRepository years;
    private final SchoolRowLock schoolLock;
    private final AuditRecorder audit;

    public ManageAcademicYears(CurrentSchool currentSchool, AcademicYearRepository years, SchoolRowLock schoolLock,
            AuditRecorder audit) {
        this.currentSchool = currentSchool;
        this.years = years;
        this.schoolLock = schoolLock;
        this.audit = audit;
    }

    @Transactional
    public PageResult<AcademicYear> list(ListQuery query) {
        currentSchool.require(Permission.ACADEMIC_STRUCTURE_READ);
        FieldErrors errors = new FieldErrors(query.inputErrors());
        AcademicYearStatus status = query.status()
                .flatMap(s -> SchoolConfigRules.enumValue(errors, "status", s, AcademicYearStatus.class))
                .orElse(null);
        errors.throwIfAny();
        return years.list(currentSchool.schoolId(), status, query.page(), query.size());
    }

    @Transactional
    public AcademicYear get(Long yearId) {
        currentSchool.require(Permission.ACADEMIC_STRUCTURE_READ);
        if (yearId == null) {
            throw new ResourceNotFoundException();
        }
        return years.find(currentSchool.schoolId(), yearId).orElseThrow(ResourceNotFoundException::new);
    }

    @Transactional
    public AcademicYear create(CreateCommand command) {
        currentSchool.require(Permission.ACADEMIC_STRUCTURE_MANAGE);
        SchoolAccess access = currentSchool.get();
        Long schoolId = access.schoolId();

        FieldErrors errors = new FieldErrors(command.inputErrors());
        String name = command.name().flatMap(v -> AcademicStructureRules.yearName(errors, v)).orElse(null);
        LocalDate startsOn = command.startsOn().flatMap(v -> AcademicStructureRules.date(errors, "startsOn", v))
                .orElse(null);
        LocalDate endsOn = command.endsOn().flatMap(v -> AcademicStructureRules.date(errors, "endsOn", v))
                .orElse(null);
        requireEndAfterStart(errors, startsOn, endsOn);
        errors.throwIfAny();

        schoolLock.lockSchool(schoolId);
        if (years.nameExists(schoolId, name, null)) {
            throw new DuplicateNameException("name");
        }
        requireNoOverlap(schoolId, startsOn, endsOn, null);
        AcademicYear created = years.insert(
                new AcademicYear(null, schoolId, name, startsOn, endsOn, false, AcademicYearStatus.PLANNED, 0));
        audit.record(SchoolConfigAuditActions.ACADEMIC_YEAR_CREATED, subject(access, created),
                AcademicStructureRules.YEAR_AUDIT, null, AcademicStructureRules.snapshot(created), null);
        return created;
    }

    @Transactional
    public AcademicYear update(UpdateCommand command) {
        currentSchool.require(Permission.ACADEMIC_STRUCTURE_MANAGE);
        SchoolAccess access = currentSchool.get();
        Long schoolId = access.schoolId();

        FieldErrors errors = new FieldErrors(command.inputErrors());
        PatchField<String> name = AcademicStructureRules.patch(errors, "name", command.name(),
                v -> AcademicStructureRules.yearName(errors, v));
        PatchField<LocalDate> startsOn = AcademicStructureRules.patch(errors, "startsOn", command.startsOn(),
                v -> AcademicStructureRules.date(errors, "startsOn", v));
        PatchField<LocalDate> endsOn = AcademicStructureRules.patch(errors, "endsOn", command.endsOn(),
                v -> AcademicStructureRules.date(errors, "endsOn", v));
        errors.throwIfAny();

        AcademicYear current = lockAndFind(schoolId, command.yearId(), command.version().orElseThrow());
        if (current.isArchived()) {
            throw yearConflict("An archived academic year is read-only.");
        }
        LocalDate nextStart = startsOn.applyTo(current.startsOn());
        LocalDate nextEnd = endsOn.applyTo(current.endsOn());
        FieldErrors dateErrors = new FieldErrors();
        requireEndAfterStart(dateErrors, nextStart, nextEnd);
        dateErrors.throwIfAny();
        AcademicYear next = new AcademicYear(current.id(), schoolId, name.applyTo(current.name()), nextStart, nextEnd,
                current.isCurrent(), current.status(), current.version());
        if (next.equals(current)) {
            return current;
        }
        if (!next.name().equals(current.name()) && years.nameExists(schoolId, next.name(), current.id())) {
            throw new DuplicateNameException("name");
        }
        if (!nextStart.equals(current.startsOn()) || !nextEnd.equals(current.endsOn())) {
            requireNoOverlap(schoolId, nextStart, nextEnd, current.id());
        }
        AcademicYear saved = years.update(next);
        audit.record(SchoolConfigAuditActions.ACADEMIC_YEAR_UPDATED, subject(access, saved),
                AcademicStructureRules.YEAR_AUDIT, AcademicStructureRules.snapshot(current),
                AcademicStructureRules.snapshot(saved), null);
        return saved;
    }

    @Transactional
    public AcademicYear setCurrent(VersionedCommand command) {
        currentSchool.require(Permission.ACADEMIC_STRUCTURE_MANAGE);
        SchoolAccess access = currentSchool.get();
        Long schoolId = access.schoolId();
        new FieldErrors(command.inputErrors()).throwIfAny();

        AcademicYear current = lockAndFind(schoolId, command.yearId(), command.version().orElseThrow());
        if (current.isArchived()) {
            throw yearConflict("An archived academic year cannot be made current.");
        }
        if (current.isCurrent()) {
            return current;
        }
        Optional<AcademicYear> previous = years.findCurrent(schoolId);
        if (previous.isPresent()) {
            AcademicYear p = previous.get();
            // Cleared and flushed first: the functional unique key allows one current year per school.
            years.update(new AcademicYear(p.id(), schoolId, p.name(), p.startsOn(), p.endsOn(), false, p.status(),
                    p.version()));
        }
        AcademicYearStatus status = current.status() == AcademicYearStatus.PLANNED ? AcademicYearStatus.ACTIVE
                : current.status();
        AcademicYear saved = years.update(new AcademicYear(current.id(), schoolId, current.name(), current.startsOn(),
                current.endsOn(), true, status, current.version()));
        audit.record(SchoolConfigAuditActions.ACADEMIC_YEAR_SET_CURRENT, subject(access, saved),
                AcademicStructureRules.YEAR_AUDIT, AcademicStructureRules.snapshot(current),
                AcademicStructureRules.snapshot(saved), previous.isEmpty() ? null
                        : Map.of("previousCurrentYearId", previous.get().id()));
        return saved;
    }

    @Transactional
    public AcademicYear archive(VersionedCommand command) {
        currentSchool.require(Permission.ACADEMIC_STRUCTURE_MANAGE);
        SchoolAccess access = currentSchool.get();
        Long schoolId = access.schoolId();
        new FieldErrors(command.inputErrors()).throwIfAny();

        AcademicYear current = lockAndFind(schoolId, command.yearId(), command.version().orElseThrow());
        if (current.isArchived()) {
            throw yearConflict("The academic year is already archived.");
        }
        if (current.isCurrent()) {
            throw yearConflict("The current academic year cannot be archived. Make another year current first.");
        }
        AcademicYear saved = years.update(new AcademicYear(current.id(), schoolId, current.name(), current.startsOn(),
                current.endsOn(), false, AcademicYearStatus.ARCHIVED, current.version()));
        audit.record(SchoolConfigAuditActions.ACADEMIC_YEAR_ARCHIVED, subject(access, saved),
                AcademicStructureRules.YEAR_AUDIT, AcademicStructureRules.snapshot(current),
                AcademicStructureRules.snapshot(saved), null);
        return saved;
    }

    private AcademicYear lockAndFind(Long schoolId, Long yearId, long version) {
        if (yearId == null) {
            throw new ResourceNotFoundException();
        }
        schoolLock.lockSchool(schoolId);
        AcademicYear current = years.find(schoolId, yearId).orElseThrow(ResourceNotFoundException::new);
        if (version != current.version()) {
            throw new VersionConflictException();
        }
        return current;
    }

    private void requireNoOverlap(Long schoolId, LocalDate startsOn, LocalDate endsOn, Long exceptYearId) {
        if (years.overlaps(schoolId, startsOn, endsOn, exceptYearId)) {
            throw new StateConflictException(AcademicStructureRules.ACADEMIC_YEAR_OVERLAP,
                    "The dates overlap another academic year of the school.",
                    List.of(new FieldError("startsOn", "overlaps another academic year"),
                            new FieldError("endsOn", "overlaps another academic year")));
        }
    }

    private static void requireEndAfterStart(FieldErrors errors, LocalDate startsOn, LocalDate endsOn) {
        if (startsOn != null && endsOn != null && !endsOn.isAfter(startsOn)) {
            errors.add("endsOn", "must be after startsOn");
        }
    }

    private static AuditRecorder.Subject subject(SchoolAccess access, AcademicYear year) {
        return new AuditRecorder.Subject(access.schoolId(), access.userId(),
                SchoolConfigAuditActions.ENTITY_ACADEMIC_YEAR, year.id());
    }

    private static StateConflictException yearConflict(String detail) {
        return new StateConflictException(AcademicStructureRules.ACADEMIC_YEAR_STATE_CONFLICT, detail);
    }
}
