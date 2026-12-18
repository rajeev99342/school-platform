package com.acme.schoolplatform.schoolconfig.application;

import com.acme.schoolplatform.auditprivacy.application.AuditRecorder;
import com.acme.schoolplatform.schoolconfig.domain.SchoolConfigAuditActions;
import com.acme.schoolplatform.schoolconfig.domain.SchoolRowLock;
import com.acme.schoolplatform.schoolconfig.domain.Subject;
import com.acme.schoolplatform.schoolconfig.domain.SubjectRepository;
import com.acme.schoolplatform.schoolconfig.domain.SubjectStatus;
import com.acme.schoolplatform.shared.api.DuplicateCodeException;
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
 * Subject use cases (ADR-030). Reads need ACADEMIC_STRUCTURE_READ, writes ACADEMIC_STRUCTURE_MANAGE.
 * A code is reserved for the school once used (any status) and immutable. An empty description in a
 * patch clears it.
 */
@ApplicationScoped
public class ManageSubjects {

    public record ListQuery(Optional<String> status, List<FieldError> inputErrors) {
    }

    public record CreateCommand(Optional<String> code, Optional<String> name, Optional<String> description,
            List<FieldError> inputErrors) {
    }

    /** {@code subjectId} is null when the path id is malformed (404 after the permission check). */
    public record UpdateCommand(Long subjectId, Optional<Long> version, PatchField<String> name,
            PatchField<String> description, PatchField<String> status, List<FieldError> inputErrors) {
    }

    private final CurrentSchool currentSchool;
    private final SubjectRepository subjects;
    private final SchoolRowLock schoolLock;
    private final AuditRecorder audit;

    public ManageSubjects(CurrentSchool currentSchool, SubjectRepository subjects, SchoolRowLock schoolLock,
            AuditRecorder audit) {
        this.currentSchool = currentSchool;
        this.subjects = subjects;
        this.schoolLock = schoolLock;
        this.audit = audit;
    }

    @Transactional
    public List<Subject> list(ListQuery query) {
        currentSchool.require(Permission.ACADEMIC_STRUCTURE_READ);
        FieldErrors errors = new FieldErrors(query.inputErrors());
        SubjectStatus status = query.status()
                .flatMap(s -> SchoolConfigRules.enumValue(errors, "status", s, SubjectStatus.class)).orElse(null);
        errors.throwIfAny();
        return subjects.list(currentSchool.schoolId(), status);
    }

    @Transactional
    public Subject create(CreateCommand command) {
        currentSchool.require(Permission.ACADEMIC_STRUCTURE_MANAGE);
        SchoolAccess access = currentSchool.get();
        Long schoolId = access.schoolId();

        FieldErrors errors = new FieldErrors(command.inputErrors());
        String code = command.code().flatMap(v -> AcademicStructureRules.code(errors, v)).orElse(null);
        String name = command.name().flatMap(v -> AcademicStructureRules.subjectName(errors, v)).orElse(null);
        String description = command.description().flatMap(v -> {
            if (v.isEmpty()) {
                errors.add("description", "must not be empty; omit the field to leave it unset");
                return Optional.<String>empty();
            }
            return AcademicStructureRules.description(errors, v);
        }).orElse(null);
        errors.throwIfAny();

        schoolLock.lockSchool(schoolId);
        if (subjects.codeExists(schoolId, code)) {
            throw new DuplicateCodeException("code");
        }
        Subject created = subjects.insert(
                new Subject(null, schoolId, code, name, description, SubjectStatus.ACTIVE, 0));
        audit.record(SchoolConfigAuditActions.SUBJECT_CREATED, subject(access, created),
                AcademicStructureRules.SUBJECT_AUDIT, null, AcademicStructureRules.snapshot(created), null);
        return created;
    }

    @Transactional
    public Subject update(UpdateCommand command) {
        currentSchool.require(Permission.ACADEMIC_STRUCTURE_MANAGE);
        SchoolAccess access = currentSchool.get();
        Long schoolId = access.schoolId();

        FieldErrors errors = new FieldErrors(command.inputErrors());
        PatchField<String> name = AcademicStructureRules.patch(errors, "name", command.name(),
                v -> AcademicStructureRules.subjectName(errors, v));
        PatchField<String> description = command.description().isSet()
                && AcademicStructureRules.description(errors, command.description().value()).isEmpty()
                        ? PatchField.absent() : command.description();
        PatchField<SubjectStatus> status = AcademicStructureRules.patch(errors, "status", command.status(),
                v -> SchoolConfigRules.enumValue(errors, "status", v, SubjectStatus.class));
        errors.throwIfAny();

        if (command.subjectId() == null) {
            throw new ResourceNotFoundException();
        }
        schoolLock.lockSchool(schoolId);
        Subject current = subjects.find(schoolId, command.subjectId()).orElseThrow(ResourceNotFoundException::new);
        if (command.version().orElseThrow() != current.version()) {
            throw new VersionConflictException();
        }
        Subject next = new Subject(current.id(), schoolId, current.code(), name.applyTo(current.name()),
                description.applyTo(current.description()), status.applyTo(current.status()), current.version());
        if (next.equals(current)) {
            return current;
        }
        Subject saved = subjects.update(next);
        audit.record(SchoolConfigAuditActions.SUBJECT_UPDATED, subject(access, saved),
                AcademicStructureRules.SUBJECT_AUDIT, AcademicStructureRules.snapshot(current),
                AcademicStructureRules.snapshot(saved), null);
        return saved;
    }

    private static AuditRecorder.Subject subject(SchoolAccess access, Subject subject) {
        return new AuditRecorder.Subject(access.schoolId(), access.userId(),
                SchoolConfigAuditActions.ENTITY_SUBJECT, subject.id());
    }
}
