package com.acme.schoolplatform.schoolconfig.application;

import com.acme.schoolplatform.auditprivacy.application.AuditRecorder;
import com.acme.schoolplatform.schoolconfig.domain.GradeLevel;
import com.acme.schoolplatform.schoolconfig.domain.GradeLevelRepository;
import com.acme.schoolplatform.schoolconfig.domain.GradeLevelStatus;
import com.acme.schoolplatform.schoolconfig.domain.SchoolConfigAuditActions;
import com.acme.schoolplatform.schoolconfig.domain.SchoolRowLock;
import com.acme.schoolplatform.shared.api.DuplicateCodeException;
import com.acme.schoolplatform.shared.api.DuplicateDisplayOrderException;
import com.acme.schoolplatform.shared.api.FieldError;
import com.acme.schoolplatform.shared.api.ResourceNotFoundException;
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
 * Grade level use cases (ADR-030). Reads need ACADEMIC_STRUCTURE_READ, writes
 * ACADEMIC_STRUCTURE_MANAGE. A code is reserved for the school once used (any status); a
 * displayOrder used by another grade is 409 DUPLICATE_DISPLAY_ORDER (never a swap). Writes run under
 * the school row lock; unique-key races map to the same 409s in PersistenceExceptionMapper.
 */
@ApplicationScoped
public class ManageGradeLevels {

    public record ListQuery(Optional<String> status, List<FieldError> inputErrors) {
    }

    public record CreateCommand(Optional<String> code, Optional<String> name, Optional<Long> displayOrder,
            List<FieldError> inputErrors) {
    }

    /** {@code gradeLevelId} is null when the path id is malformed (404 after the permission check). */
    public record UpdateCommand(Long gradeLevelId, Optional<Long> version, PatchField<String> name,
            PatchField<Long> displayOrder, PatchField<String> status, List<FieldError> inputErrors) {
    }

    private final CurrentSchool currentSchool;
    private final GradeLevelRepository grades;
    private final SchoolRowLock schoolLock;
    private final AuditRecorder audit;

    public ManageGradeLevels(CurrentSchool currentSchool, GradeLevelRepository grades, SchoolRowLock schoolLock,
            AuditRecorder audit) {
        this.currentSchool = currentSchool;
        this.grades = grades;
        this.schoolLock = schoolLock;
        this.audit = audit;
    }

    @Transactional
    public List<GradeLevel> list(ListQuery query) {
        currentSchool.require(Permission.ACADEMIC_STRUCTURE_READ);
        FieldErrors errors = new FieldErrors(query.inputErrors());
        GradeLevelStatus status = query.status()
                .flatMap(s -> SchoolConfigRules.enumValue(errors, "status", s, GradeLevelStatus.class)).orElse(null);
        errors.throwIfAny();
        return grades.list(currentSchool.schoolId(), status);
    }

    @Transactional
    public GradeLevel create(CreateCommand command) {
        currentSchool.require(Permission.ACADEMIC_STRUCTURE_MANAGE);
        SchoolAccess access = currentSchool.get();
        Long schoolId = access.schoolId();

        FieldErrors errors = new FieldErrors(command.inputErrors());
        String code = command.code().flatMap(v -> AcademicStructureRules.code(errors, v)).orElse(null);
        String name = command.name().flatMap(v -> AcademicStructureRules.gradeName(errors, v)).orElse(null);
        Long order = command.displayOrder().flatMap(v -> AcademicStructureRules.range(errors, "displayOrder", v, 0, 999))
                .orElse(null);
        errors.throwIfAny();

        schoolLock.lockSchool(schoolId);
        if (grades.codeExists(schoolId, code)) {
            throw new DuplicateCodeException("code");
        }
        if (grades.displayOrderExists(schoolId, order.intValue(), null)) {
            throw new DuplicateDisplayOrderException();
        }
        GradeLevel created = grades.insert(
                new GradeLevel(null, schoolId, code, name, order.intValue(), GradeLevelStatus.ACTIVE, 0));
        audit.record(SchoolConfigAuditActions.GRADE_LEVEL_CREATED, subject(access, created),
                AcademicStructureRules.GRADE_AUDIT, null, AcademicStructureRules.snapshot(created), null);
        return created;
    }

    @Transactional
    public GradeLevel update(UpdateCommand command) {
        currentSchool.require(Permission.ACADEMIC_STRUCTURE_MANAGE);
        SchoolAccess access = currentSchool.get();
        Long schoolId = access.schoolId();

        FieldErrors errors = new FieldErrors(command.inputErrors());
        PatchField<String> name = AcademicStructureRules.patch(errors, "name", command.name(),
                v -> AcademicStructureRules.gradeName(errors, v));
        PatchField<Long> order = AcademicStructureRules.patchNumber(errors, "displayOrder", command.displayOrder(),
                v -> AcademicStructureRules.range(errors, "displayOrder", v, 0, 999));
        PatchField<GradeLevelStatus> status = AcademicStructureRules.patch(errors, "status", command.status(),
                v -> SchoolConfigRules.enumValue(errors, "status", v, GradeLevelStatus.class));
        errors.throwIfAny();

        if (command.gradeLevelId() == null) {
            throw new ResourceNotFoundException();
        }
        schoolLock.lockSchool(schoolId);
        GradeLevel current = grades.find(schoolId, command.gradeLevelId()).orElseThrow(ResourceNotFoundException::new);
        if (command.version().orElseThrow() != current.version()) {
            throw new VersionConflictException();
        }
        GradeLevel next = new GradeLevel(current.id(), schoolId, current.code(), name.applyTo(current.name()),
                order.isSet() ? order.value().intValue() : current.displayOrder(), status.applyTo(current.status()),
                current.version());
        if (next.equals(current)) {
            return current;
        }
        if (next.displayOrder() != current.displayOrder()
                && grades.displayOrderExists(schoolId, next.displayOrder(), current.id())) {
            throw new DuplicateDisplayOrderException();
        }
        GradeLevel saved = grades.update(next);
        audit.record(SchoolConfigAuditActions.GRADE_LEVEL_UPDATED, subject(access, saved),
                AcademicStructureRules.GRADE_AUDIT, AcademicStructureRules.snapshot(current),
                AcademicStructureRules.snapshot(saved), null);
        return saved;
    }

    private static AuditRecorder.Subject subject(SchoolAccess access, GradeLevel grade) {
        return new AuditRecorder.Subject(access.schoolId(), access.userId(),
                SchoolConfigAuditActions.ENTITY_GRADE_LEVEL, grade.id());
    }
}
