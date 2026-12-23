package com.acme.schoolplatform.schoolconfig.application;

import com.acme.schoolplatform.auditprivacy.application.AuditRecorder;
import com.acme.schoolplatform.schoolconfig.domain.AcademicYear;
import com.acme.schoolplatform.schoolconfig.domain.AcademicYearRepository;
import com.acme.schoolplatform.schoolconfig.domain.Campus;
import com.acme.schoolplatform.schoolconfig.domain.CampusRepository;
import com.acme.schoolplatform.schoolconfig.domain.GradeLevel;
import com.acme.schoolplatform.schoolconfig.domain.GradeLevelRepository;
import com.acme.schoolplatform.schoolconfig.domain.GradeLevelStatus;
import com.acme.schoolplatform.schoolconfig.domain.SchoolConfigAuditActions;
import com.acme.schoolplatform.schoolconfig.domain.SchoolRowLock;
import com.acme.schoolplatform.schoolconfig.domain.Section;
import com.acme.schoolplatform.schoolconfig.domain.SectionRepository;
import com.acme.schoolplatform.schoolconfig.domain.SectionStatus;
import com.acme.schoolplatform.shared.api.DuplicateNameException;
import com.acme.schoolplatform.shared.api.FieldError;
import com.acme.schoolplatform.shared.api.ResourceNotFoundException;
import com.acme.schoolplatform.shared.api.StateConflictException;
import com.acme.schoolplatform.shared.api.VersionConflictException;
import com.acme.schoolplatform.shared.auth.CurrentSchool;
import com.acme.schoolplatform.shared.auth.Permission;
import com.acme.schoolplatform.shared.auth.SchoolAccess;
import com.acme.schoolplatform.shared.validation.FieldErrors;
import com.acme.schoolplatform.shared.validation.PatchField;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.transaction.Transactional;
import java.util.List;
import java.util.Optional;

/**
 * Section use cases (ADR-030). Reads need ACADEMIC_STRUCTURE_READ, writes ACADEMIC_STRUCTURE_MANAGE.
 * A section belongs to one academic year, grade level and campus of the school; year and grade are
 * immutable. Every referenced id is resolved inside the school: a missing or foreign id is the same
 * 404. Writes run under the school row lock (so a section never lands in a year that is being
 * archived). Order on writes: input rules (400), 404, version, state (409 SECTION_STATE_CONFLICT),
 * duplicate name. A section of an archived year is read-only.
 */
@ApplicationScoped
public class ManageSections {

    public record ListQuery(Optional<Long> academicYearId, Optional<Long> gradeLevelId, Optional<String> status,
            List<FieldError> inputErrors) {
    }

    public record CreateCommand(Optional<Long> academicYearId, Optional<Long> gradeLevelId, Optional<Long> campusId,
            Optional<String> name, Optional<Long> capacity, List<FieldError> inputErrors) {
    }

    /** {@code sectionId} is null when the path id is malformed. {@code capacity} 0 clears it. */
    public record UpdateCommand(Long sectionId, Optional<Long> version, PatchField<String> name,
            PatchField<Long> capacity, PatchField<Long> campusId, List<FieldError> inputErrors) {
    }

    public record ArchiveCommand(Long sectionId, Optional<Long> version, List<FieldError> inputErrors) {
    }

    private final CurrentSchool currentSchool;
    private final SectionRepository sections;
    private final AcademicYearRepository years;
    private final GradeLevelRepository grades;
    private final CampusRepository campuses;
    private final SchoolRowLock schoolLock;
    private final AuditRecorder audit;

    public ManageSections(CurrentSchool currentSchool, SectionRepository sections, AcademicYearRepository years,
            GradeLevelRepository grades, CampusRepository campuses, SchoolRowLock schoolLock, AuditRecorder audit) {
        this.currentSchool = currentSchool;
        this.sections = sections;
        this.years = years;
        this.grades = grades;
        this.campuses = campuses;
        this.schoolLock = schoolLock;
        this.audit = audit;
    }

    @Transactional
    public List<Section> list(ListQuery query) {
        currentSchool.require(Permission.ACADEMIC_STRUCTURE_READ);
        Long schoolId = currentSchool.schoolId();
        FieldErrors errors = new FieldErrors(query.inputErrors());
        SectionStatus status = query.status()
                .flatMap(s -> SchoolConfigRules.enumValue(errors, "status", s, SectionStatus.class)).orElse(null);
        errors.throwIfAny();

        Long yearId;
        if (query.academicYearId().isPresent()) {
            yearId = years.find(schoolId, query.academicYearId().get()).orElseThrow(ResourceNotFoundException::new)
                    .id();
        } else {
            Optional<AcademicYear> current = years.findCurrent(schoolId);
            if (current.isEmpty()) {
                return List.of();
            }
            yearId = current.get().id();
        }
        return sections.list(schoolId, yearId, query.gradeLevelId().orElse(null), status);
    }

    @Transactional
    public Section get(Long sectionId) {
        currentSchool.require(Permission.ACADEMIC_STRUCTURE_READ);
        if (sectionId == null) {
            throw new ResourceNotFoundException();
        }
        return sections.find(currentSchool.schoolId(), sectionId).orElseThrow(ResourceNotFoundException::new);
    }

    @Transactional
    public Section create(CreateCommand command) {
        currentSchool.require(Permission.ACADEMIC_STRUCTURE_MANAGE);
        SchoolAccess access = currentSchool.get();
        Long schoolId = access.schoolId();

        FieldErrors errors = new FieldErrors(command.inputErrors());
        Long yearId = command.academicYearId().flatMap(v -> AcademicStructureRules.id(errors, "academicYearId", v))
                .orElse(null);
        Long gradeId = command.gradeLevelId().flatMap(v -> AcademicStructureRules.id(errors, "gradeLevelId", v))
                .orElse(null);
        Long campusId = command.campusId().flatMap(v -> AcademicStructureRules.id(errors, "campusId", v))
                .orElse(null);
        String name = command.name().flatMap(v -> AcademicStructureRules.sectionName(errors, v)).orElse(null);
        Integer capacity = command.capacity().flatMap(v -> AcademicStructureRules.range(errors, "capacity", v, 1, 200))
                .map(Long::intValue).orElse(null);
        errors.throwIfAny();

        schoolLock.lockSchool(schoolId);
        AcademicYear year = years.find(schoolId, yearId).orElseThrow(ResourceNotFoundException::new);
        GradeLevel grade = grades.find(schoolId, gradeId).orElseThrow(ResourceNotFoundException::new);
        Campus campus = campuses.find(schoolId, campusId).orElseThrow(ResourceNotFoundException::new);
        if (year.isArchived()) {
            throw conflict("The academic year is archived.", "academicYearId", "is archived");
        }
        if (grade.status() != GradeLevelStatus.ACTIVE) {
            throw conflict("The grade level is inactive.", "gradeLevelId", "is inactive");
        }
        if (!campus.isActive()) {
            throw conflict("The campus is inactive.", "campusId", "is inactive");
        }
        if (sections.nameExists(schoolId, yearId, gradeId, name, null)) {
            throw new DuplicateNameException("name");
        }
        Section created = sections.insert(
                new Section(null, schoolId, yearId, gradeId, campusId, name, capacity, SectionStatus.ACTIVE, 0));
        audit.record(SchoolConfigAuditActions.SECTION_CREATED, subject(access, created),
                AcademicStructureRules.SECTION_AUDIT, null, AcademicStructureRules.snapshot(created), null);
        return created;
    }

    @Transactional
    public Section update(UpdateCommand command) {
        currentSchool.require(Permission.ACADEMIC_STRUCTURE_MANAGE);
        SchoolAccess access = currentSchool.get();
        Long schoolId = access.schoolId();

        FieldErrors errors = new FieldErrors(command.inputErrors());
        PatchField<String> name = AcademicStructureRules.patch(errors, "name", command.name(),
                v -> AcademicStructureRules.sectionName(errors, v));
        PatchField<Long> capacity = AcademicStructureRules.patchNumber(errors, "capacity", command.capacity(),
                v -> AcademicStructureRules.range(errors, "capacity", v, 0, 200));
        PatchField<Long> campusId = AcademicStructureRules.patchNumber(errors, "campusId", command.campusId(),
                v -> AcademicStructureRules.id(errors, "campusId", v));
        errors.throwIfAny();

        Section current = lockAndFind(schoolId, command.sectionId(), command.version().orElseThrow());
        requireWritable(schoolId, current);
        Long nextCampusId = campusId.isSet() ? campusId.value() : current.campusId();
        if (!nextCampusId.equals(current.campusId())) {
            Campus campus = campuses.find(schoolId, nextCampusId).orElseThrow(ResourceNotFoundException::new);
            if (!campus.isActive()) {
                throw conflict("The campus is inactive.", "campusId", "is inactive");
            }
        }
        Integer nextCapacity = capacity.isSet() ? (capacity.value() == 0 ? null : capacity.value().intValue())
                : current.capacity();
        Section next = new Section(current.id(), schoolId, current.academicYearId(), current.gradeLevelId(),
                nextCampusId, name.applyTo(current.name()), nextCapacity, current.status(), current.version());
        if (next.equals(current)) {
            return current;
        }
        if (!next.name().equals(current.name()) && sections.nameExists(schoolId, current.academicYearId(),
                current.gradeLevelId(), next.name(), current.id())) {
            throw new DuplicateNameException("name");
        }
        Section saved = sections.update(next);
        audit.record(SchoolConfigAuditActions.SECTION_UPDATED, subject(access, saved),
                AcademicStructureRules.SECTION_AUDIT, AcademicStructureRules.snapshot(current),
                AcademicStructureRules.snapshot(saved), null);
        return saved;
    }

    @Transactional
    public Section archive(ArchiveCommand command) {
        currentSchool.require(Permission.ACADEMIC_STRUCTURE_MANAGE);
        SchoolAccess access = currentSchool.get();
        Long schoolId = access.schoolId();
        new FieldErrors(command.inputErrors()).throwIfAny();

        Section current = lockAndFind(schoolId, command.sectionId(), command.version().orElseThrow());
        requireWritable(schoolId, current);
        Section saved = sections.update(new Section(current.id(), schoolId, current.academicYearId(),
                current.gradeLevelId(), current.campusId(), current.name(), current.capacity(),
                SectionStatus.ARCHIVED, current.version()));
        audit.record(SchoolConfigAuditActions.SECTION_ARCHIVED, subject(access, saved),
                AcademicStructureRules.SECTION_AUDIT, AcademicStructureRules.snapshot(current),
                AcademicStructureRules.snapshot(saved), null);
        return saved;
    }

    private Section lockAndFind(Long schoolId, Long sectionId, long version) {
        if (sectionId == null) {
            throw new ResourceNotFoundException();
        }
        schoolLock.lockSchool(schoolId);
        Section current = sections.find(schoolId, sectionId).orElseThrow(ResourceNotFoundException::new);
        if (version != current.version()) {
            throw new VersionConflictException();
        }
        return current;
    }

    private void requireWritable(Long schoolId, Section section) {
        if (section.status() == SectionStatus.ARCHIVED) {
            throw new StateConflictException(AcademicStructureRules.SECTION_STATE_CONFLICT,
                    "An archived section is read-only.");
        }
        AcademicYear year = years.find(schoolId, section.academicYearId())
                .orElseThrow(() -> new IllegalStateException("The section's academic year is missing"));
        if (year.isArchived()) {
            throw new StateConflictException(AcademicStructureRules.SECTION_STATE_CONFLICT,
                    "A section of an archived academic year is read-only.");
        }
    }

    private static StateConflictException conflict(String detail, String field, String message) {
        return new StateConflictException(AcademicStructureRules.SECTION_STATE_CONFLICT, detail,
                List.of(new FieldError(field, message)));
    }

    private static AuditRecorder.Subject subject(SchoolAccess access, Section section) {
        return new AuditRecorder.Subject(access.schoolId(), access.userId(), SchoolConfigAuditActions.ENTITY_SECTION,
                section.id());
    }
}
