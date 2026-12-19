import 'package:school_api_client/school_api_client.dart';

import '../../core/l10n/strings.dart';
import 'field_rules.dart';

/// Editable school profile fields (ADR-027), keyed by their JSON property
/// name, so a server `fieldErrors[].field` maps straight to a form field.
abstract final class ProfileFields {
  static const String name = 'name';
  static const String shortName = 'shortName';
  static const String board = 'board';
  static const String managementType = 'managementType';
  static const String affiliationNumber = 'affiliationNumber';
  static const String udiseCode = 'udiseCode';
  static const String establishedYear = 'establishedYear';
  static const String mediumOfInstruction = 'mediumOfInstruction';
  static const String contactPhone = 'contactPhone';
  static const String contactEmail = 'contactEmail';
  static const String website = 'website';
  static const String timezone = 'timezone';

  static const List<String> all = <String>[
    name,
    shortName,
    board,
    managementType,
    affiliationNumber,
    udiseCode,
    establishedYear,
    mediumOfInstruction,
    contactPhone,
    contactEmail,
    website,
    timezone,
  ];
}

/// The form's text for every editable field of [profile]: unset is `''`,
/// enums are their wire names.
Map<String, String> profileFormValues(SchoolProfile profile) =>
    Map<String, String>.unmodifiable(<String, String>{
      ProfileFields.name: profile.name,
      ProfileFields.shortName: profile.shortName ?? '',
      ProfileFields.board: profile.board.name,
      ProfileFields.managementType: profile.managementType?.name ?? '',
      ProfileFields.affiliationNumber: profile.affiliationNumber ?? '',
      ProfileFields.udiseCode: profile.udiseCode ?? '',
      ProfileFields.establishedYear: profile.establishedYear?.toString() ?? '',
      ProfileFields.mediumOfInstruction: profile.mediumOfInstruction ?? '',
      ProfileFields.contactPhone: profile.contactPhone ?? '',
      ProfileFields.contactEmail: profile.contactEmail ?? '',
      ProfileFields.website: profile.website ?? '',
      ProfileFields.timezone: profile.timezone,
    });

/// Client-side errors for [values] edited from [original], keyed by field.
Map<String, String> validateProfile(
  SchoolProfile original,
  Map<String, String> values, {
  required int currentYear,
}) => validateProfileValues(
  values,
  before: profileFormValues(original),
  currentYear: currentYear,
);

/// Client-side errors for profile [values], keyed by field. [before] is the
/// stored text (all `''` for a new school): a field that is set there
/// cannot be cleared when its rule says so. Every field in [required] must
/// be filled (the creation rules, ADR-028).
Map<String, String> validateProfileValues(
  Map<String, String> values, {
  required Map<String, String> before,
  required int currentYear,
  Set<String> required = const <String>{},
}) {
  final Map<String, String> errors = <String, String>{};
  String v(String field) => values[field] ?? '';
  void check(String field, String? error) {
    if (error != null) {
      errors[field] = error;
    }
  }

  String? optionalText(String field, int max) =>
      v(field).isEmpty ? null : FieldRules.text(v(field), max: max);
  String? notClearable(String field, String? Function(String) rule) {
    if (v(field).isEmpty) {
      return (before[field] ?? '').isEmpty ? null : Strings.errCannotClear;
    }
    return rule(v(field));
  }

  check(ProfileFields.name, FieldRules.schoolName(v(ProfileFields.name)));
  check(ProfileFields.shortName, optionalText(ProfileFields.shortName, 40));
  check(
    ProfileFields.board,
    v(ProfileFields.board).isEmpty ? Strings.errRequired : null,
  );
  check(
    ProfileFields.managementType,
    notClearable(ProfileFields.managementType, (_) => null),
  );
  check(
    ProfileFields.affiliationNumber,
    optionalText(ProfileFields.affiliationNumber, 30),
  );
  check(
    ProfileFields.udiseCode,
    v(ProfileFields.udiseCode).isEmpty
        ? null
        : FieldRules.udiseCode(v(ProfileFields.udiseCode)),
  );
  check(
    ProfileFields.establishedYear,
    notClearable(
      ProfileFields.establishedYear,
      (String s) => FieldRules.establishedYear(s, currentYear: currentYear),
    ),
  );
  check(
    ProfileFields.mediumOfInstruction,
    optionalText(ProfileFields.mediumOfInstruction, 40),
  );
  for (final (String field, String? Function(String) rule)
      in <(String, String? Function(String))>[
        (ProfileFields.contactPhone, FieldRules.phone),
        (ProfileFields.contactEmail, FieldRules.email),
        (ProfileFields.website, FieldRules.website),
      ]) {
    check(field, v(field).isEmpty ? null : rule(v(field)));
  }
  check(
    ProfileFields.timezone,
    v(ProfileFields.timezone).isEmpty ? Strings.errRequired : null,
  );
  for (final String field in required) {
    if (v(field).isEmpty) {
      errors.putIfAbsent(field, () => Strings.errRequired);
    }
  }
  return errors;
}

/// The merge patch for [values] edited from [original]: `version` plus only
/// the changed fields, or null when nothing changed. An emptied optional
/// text field is sent as `""` (clear); the phone is sent in E.164 form.
/// Call it with values that pass [validateProfile].
SchoolProfilePatch? profilePatch(
  SchoolProfile original,
  Map<String, String> values,
) {
  final Map<String, String> before = profileFormValues(original);
  String? changed(String field) {
    final String value = field == ProfileFields.contactPhone
        ? phoneToSend(values[field] ?? '')
        : values[field] ?? '';
    return value == before[field] ? null : value;
  }

  final Map<String, String> diff = <String, String>{
    for (final String field in ProfileFields.all)
      if (changed(field) case final String value) field: value,
  };
  // Enum and number fields are never cleared (validation refuses it).
  for (final String field in <String>[
    ProfileFields.managementType,
    ProfileFields.establishedYear,
    ProfileFields.board,
    ProfileFields.timezone,
    ProfileFields.name,
  ]) {
    if (diff[field] == '') {
      diff.remove(field);
    }
  }
  if (diff.isEmpty) {
    return null;
  }
  return SchoolProfilePatch((SchoolProfilePatchBuilder b) {
    b
      ..version = original.version
      ..name = diff[ProfileFields.name]
      ..shortName = diff[ProfileFields.shortName]
      ..board = _enumOrNull(diff[ProfileFields.board], SchoolBoard.valueOf)
      ..managementType = _enumOrNull(
        diff[ProfileFields.managementType],
        SchoolManagementType.valueOf,
      )
      ..affiliationNumber = diff[ProfileFields.affiliationNumber]
      ..udiseCode = diff[ProfileFields.udiseCode]
      ..establishedYear = int.tryParse(
        diff[ProfileFields.establishedYear] ?? '',
      )
      ..mediumOfInstruction = diff[ProfileFields.mediumOfInstruction]
      ..contactPhone = diff[ProfileFields.contactPhone]
      ..contactEmail = diff[ProfileFields.contactEmail]
      ..website = diff[ProfileFields.website]
      ..timezone = diff[ProfileFields.timezone];
  });
}

/// [value] as sent: a phone number in E.164 form (`''` stays `''`).
String phoneToSend(String value) =>
    value.isEmpty ? '' : FieldRules.normalizePhone(value) ?? value;

T? _enumOrNull<T>(String? wire, T Function(String) valueOf) =>
    wire == null ? null : valueOf(wire);
