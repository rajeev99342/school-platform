import 'package:school_api_client/school_api_client.dart';

import '../../../core/l10n/strings.dart';
import '../../../shared/school_config/field_rules.dart';

/// Form fields of the academic-structure dialogs, keyed by their
/// request-body name (the server's `fieldErrors[].field`). Dates are
/// `yyyy-MM-dd` text and ids are decimal text, like every other value.
abstract final class YearFields {
  static const String name = 'name';
  static const String startsOn = 'startsOn';
  static const String endsOn = 'endsOn';
}

abstract final class GradeFields {
  static const String code = 'code';
  static const String name = 'name';
  static const String displayOrder = 'displayOrder';
}

abstract final class SectionFields {
  static const String academicYearId = 'academicYearId';
  static const String gradeLevelId = 'gradeLevelId';
  static const String campusId = 'campusId';
  static const String name = 'name';
  static const String capacity = 'capacity';
}

abstract final class SubjectFields {
  static const String code = 'code';
  static const String name = 'name';
  static const String description = 'description';
}

final RegExp _structureCode = RegExp(r'^[A-Z0-9][A-Z0-9-]{0,19}$');
final RegExp _isoDate = RegExp(r'^[0-9]{4}-[0-9]{2}-[0-9]{2}$');

/// The date of [text] (`yyyy-MM-dd`), or null when it is not a real date.
Date? parseDate(String text) {
  if (!_isoDate.hasMatch(text)) {
    return null;
  }
  final int year = int.parse(text.substring(0, 4));
  final int month = int.parse(text.substring(5, 7));
  final int day = int.parse(text.substring(8, 10));
  final DateTime check = DateTime.utc(year, month, day);
  if (check.year != year || check.month != month || check.day != day) {
    return null;
  }
  return Date(year, month, day);
}

String _required(String value) => value.isEmpty ? Strings.errRequired : '';

/// The first error of [rules] for [value], or null.
String? _first(String value, List<String? Function(String)> rules) {
  for (final String? Function(String) rule in rules) {
    final String? error = rule(value);
    if (error != null) {
      return error;
    }
  }
  return null;
}

String? _requiredText(String value, int max) =>
    value.isEmpty ? Strings.errRequired : FieldRules.text(value, max: max);

String? _wholeNumber(String value, int min, int max, String message) {
  final int? n = RegExp(r'^[0-9]{1,4}$').hasMatch(value)
      ? int.tryParse(value)
      : null;
  return n == null || n < min || n > max ? message : null;
}

// Academic years

Map<String, String> yearFormValues(AcademicYear? year) =>
    Map<String, String>.unmodifiable(<String, String>{
      YearFields.name: year?.name ?? '',
      YearFields.startsOn: year?.startsOn.toString() ?? '',
      YearFields.endsOn: year?.endsOn.toString() ?? '',
    });

Map<String, String> validateYear(Map<String, String> values) {
  final Map<String, String> errors = <String, String>{};
  String v(String f) => values[f] ?? '';
  final String? name = _requiredText(v(YearFields.name), 80);
  if (name != null) {
    errors[YearFields.name] = name;
  }
  final Date? start = parseDate(v(YearFields.startsOn));
  final Date? end = parseDate(v(YearFields.endsOn));
  if (start == null) {
    errors[YearFields.startsOn] = v(YearFields.startsOn).isEmpty
        ? Strings.errRequired
        : Strings.errDate;
  }
  if (end == null) {
    errors[YearFields.endsOn] = v(YearFields.endsOn).isEmpty
        ? Strings.errRequired
        : Strings.errDate;
  } else if (start != null && end.compareTo(start) <= 0) {
    errors[YearFields.endsOn] = Strings.errEndsAfterStart;
  }
  return errors;
}

AcademicYearCreate yearCreate(Map<String, String> values) => AcademicYearCreate(
  (AcademicYearCreateBuilder b) => b
    ..name = values[YearFields.name] ?? ''
    ..startsOn = parseDate(values[YearFields.startsOn] ?? '')
    ..endsOn = parseDate(values[YearFields.endsOn] ?? ''),
);

/// Merge patch of the changed fields of [original], or null when nothing
/// changed.
AcademicYearPatch? yearPatch(
  AcademicYear original,
  Map<String, String> values,
) {
  final Map<String, String> before = yearFormValues(original);
  bool changed(String f) => (values[f] ?? '') != before[f];
  if (!<String>[
    YearFields.name,
    YearFields.startsOn,
    YearFields.endsOn,
  ].any(changed)) {
    return null;
  }
  return AcademicYearPatch(
    (AcademicYearPatchBuilder b) => b
      ..version = original.version
      ..name = changed(YearFields.name) ? values[YearFields.name] : null
      ..startsOn = changed(YearFields.startsOn)
          ? parseDate(values[YearFields.startsOn] ?? '')
          : null
      ..endsOn = changed(YearFields.endsOn)
          ? parseDate(values[YearFields.endsOn] ?? '')
          : null,
  );
}

// Grade levels

Map<String, String> gradeFormValues(GradeLevel? grade) =>
    Map<String, String>.unmodifiable(<String, String>{
      GradeFields.code: grade?.code ?? '',
      GradeFields.name: grade?.name ?? '',
      GradeFields.displayOrder: grade?.displayOrder.toString() ?? '',
    });

/// The code is checked only when [creating] (it is immutable afterwards).
Map<String, String> validateGrade(
  Map<String, String> values, {
  required bool creating,
}) {
  final Map<String, String> errors = <String, String>{};
  String v(String f) => values[f] ?? '';
  if (creating) {
    final String? code = _first(v(GradeFields.code), <String? Function(String)>[
      (String s) => s.isEmpty ? Strings.errRequired : null,
      (String s) => _structureCode.hasMatch(s) ? null : Strings.errGradeCode,
    ]);
    if (code != null) {
      errors[GradeFields.code] = code;
    }
  }
  final String? name = _requiredText(v(GradeFields.name), 80);
  if (name != null) {
    errors[GradeFields.name] = name;
  }
  final String order = v(GradeFields.displayOrder);
  final String? orderError = order.isEmpty
      ? Strings.errRequired
      : _wholeNumber(order, 0, 999, Strings.errDisplayOrder);
  if (orderError != null) {
    errors[GradeFields.displayOrder] = orderError;
  }
  return errors;
}

GradeLevelCreate gradeCreate(Map<String, String> values) => GradeLevelCreate(
  (GradeLevelCreateBuilder b) => b
    ..code = values[GradeFields.code] ?? ''
    ..name = values[GradeFields.name] ?? ''
    ..displayOrder = int.parse(values[GradeFields.displayOrder] ?? '0'),
);

GradeLevelPatch? gradePatch(GradeLevel original, Map<String, String> values) {
  final Map<String, String> before = gradeFormValues(original);
  bool changed(String f) => (values[f] ?? '') != before[f];
  if (!changed(GradeFields.name) && !changed(GradeFields.displayOrder)) {
    return null;
  }
  return GradeLevelPatch(
    (GradeLevelPatchBuilder b) => b
      ..version = original.version
      ..name = changed(GradeFields.name) ? values[GradeFields.name] : null
      ..displayOrder = changed(GradeFields.displayOrder)
          ? int.parse(values[GradeFields.displayOrder] ?? '0')
          : null,
  );
}

/// Activates or deactivates [grade].
GradeLevelPatch gradeStatusPatch(GradeLevel grade, GradeLevelStatus status) =>
    GradeLevelPatch(
      (GradeLevelPatchBuilder b) => b
        ..version = grade.version
        ..status = status,
    );

// Sections

/// Form text of [section], or of a new section in [academicYearId] when
/// null.
Map<String, String> sectionFormValues(
  Section? section, {
  int? academicYearId,
  int? gradeLevelId,
  int? campusId,
}) => Map<String, String>.unmodifiable(<String, String>{
  SectionFields.academicYearId:
      (section?.academicYearId ?? academicYearId)?.toString() ?? '',
  SectionFields.gradeLevelId:
      (section?.gradeLevelId ?? gradeLevelId)?.toString() ?? '',
  SectionFields.campusId: (section?.campusId ?? campusId)?.toString() ?? '',
  SectionFields.name: section?.name ?? '',
  SectionFields.capacity: section?.capacity?.toString() ?? '',
});

/// The year and grade are chosen only when [creating] (immutable after).
Map<String, String> validateSection(
  Map<String, String> values, {
  required bool creating,
}) {
  final Map<String, String> errors = <String, String>{};
  String v(String f) => values[f] ?? '';
  if (creating) {
    for (final String f in <String>[
      SectionFields.academicYearId,
      SectionFields.gradeLevelId,
    ]) {
      final String e = _required(v(f));
      if (e.isNotEmpty) {
        errors[f] = e;
      }
    }
  }
  if (v(SectionFields.campusId).isEmpty) {
    errors[SectionFields.campusId] = Strings.errRequired;
  }
  final String? name = _requiredText(v(SectionFields.name), 40);
  if (name != null) {
    errors[SectionFields.name] = name;
  }
  final String capacity = v(SectionFields.capacity);
  if (capacity.isNotEmpty) {
    final String? e = _wholeNumber(capacity, 1, 200, Strings.errCapacity);
    if (e != null) {
      errors[SectionFields.capacity] = e;
    }
  }
  return errors;
}

SectionCreate sectionCreate(Map<String, String> values) {
  final String capacity = values[SectionFields.capacity] ?? '';
  return SectionCreate(
    (SectionCreateBuilder b) => b
      ..academicYearId = int.parse(values[SectionFields.academicYearId] ?? '0')
      ..gradeLevelId = int.parse(values[SectionFields.gradeLevelId] ?? '0')
      ..campusId = int.parse(values[SectionFields.campusId] ?? '0')
      ..name = values[SectionFields.name] ?? ''
      ..capacity = capacity.isEmpty ? null : int.parse(capacity),
  );
}

/// Merge patch of the name, capacity and campus of [original] (year and
/// grade are immutable). An emptied capacity is sent as `0`, which clears
/// it (contract 1.5.0). Null when nothing changed.
SectionPatch? sectionPatch(Section original, Map<String, String> values) {
  final Map<String, String> before = sectionFormValues(original);
  bool changed(String f) => (values[f] ?? '') != before[f];
  if (!changed(SectionFields.name) &&
      !changed(SectionFields.capacity) &&
      !changed(SectionFields.campusId)) {
    return null;
  }
  final String capacity = values[SectionFields.capacity] ?? '';
  return SectionPatch(
    (SectionPatchBuilder b) => b
      ..version = original.version
      ..name = changed(SectionFields.name) ? values[SectionFields.name] : null
      ..capacity = changed(SectionFields.capacity)
          ? (capacity.isEmpty ? 0 : int.parse(capacity))
          : null
      ..campusId = changed(SectionFields.campusId)
          ? int.parse(values[SectionFields.campusId] ?? '0')
          : null,
  );
}

// Subjects

Map<String, String> subjectFormValues(Subject? subject) =>
    Map<String, String>.unmodifiable(<String, String>{
      SubjectFields.code: subject?.code ?? '',
      SubjectFields.name: subject?.name ?? '',
      SubjectFields.description: subject?.description ?? '',
    });

Map<String, String> validateSubject(
  Map<String, String> values, {
  required bool creating,
}) {
  final Map<String, String> errors = <String, String>{};
  String v(String f) => values[f] ?? '';
  if (creating) {
    final String? code =
        _first(v(SubjectFields.code), <String? Function(String)>[
          (String s) => s.isEmpty ? Strings.errRequired : null,
          (String s) =>
              _structureCode.hasMatch(s) ? null : Strings.errSubjectCode,
        ]);
    if (code != null) {
      errors[SubjectFields.code] = code;
    }
  }
  final String? name = _requiredText(v(SubjectFields.name), 120);
  if (name != null) {
    errors[SubjectFields.name] = name;
  }
  final String description = v(SubjectFields.description);
  if (description.isNotEmpty) {
    final String? e = FieldRules.text(description, max: 500);
    if (e != null) {
      errors[SubjectFields.description] = e;
    }
  }
  return errors;
}

SubjectCreate subjectCreate(Map<String, String> values) {
  final String description = values[SubjectFields.description] ?? '';
  return SubjectCreate(
    (SubjectCreateBuilder b) => b
      ..code = values[SubjectFields.code] ?? ''
      ..name = values[SubjectFields.name] ?? ''
      ..description = description.isEmpty ? null : description,
  );
}

/// Merge patch of the name and description of [original]; an emptied
/// description is sent as `""`, which clears it (contract 1.5.0).
SubjectPatch? subjectPatch(Subject original, Map<String, String> values) {
  final Map<String, String> before = subjectFormValues(original);
  bool changed(String f) => (values[f] ?? '') != before[f];
  if (!changed(SubjectFields.name) && !changed(SubjectFields.description)) {
    return null;
  }
  return SubjectPatch(
    (SubjectPatchBuilder b) => b
      ..version = original.version
      ..name = changed(SubjectFields.name) ? values[SubjectFields.name] : null
      ..description = changed(SubjectFields.description)
          ? values[SubjectFields.description]
          : null,
  );
}

SubjectPatch subjectStatusPatch(Subject subject, SubjectStatus status) =>
    SubjectPatch(
      (SubjectPatchBuilder b) => b
        ..version = subject.version
        ..status = status,
    );
