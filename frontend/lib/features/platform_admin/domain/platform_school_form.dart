import 'package:school_api_client/school_api_client.dart';

import '../../../core/l10n/strings.dart';
import '../../../shared/school_config/campus_form.dart';
import '../../../shared/school_config/profile_form.dart';
import '../../../shared/school_config/reference_data.dart';

/// Fields of the Platform Admin's school form (ADR-028): the profile fields
/// ([ProfileFields], keyed by JSON name), the default campus name and the
/// default campus address ([CampusFields.address], `address.*`).
abstract final class PlatformSchoolFields {
  /// The default campus name. Its own key, because the profile `name` is
  /// the school name; a server field error `name` on the default-campus
  /// request is moved here.
  static const String campusName = 'defaultCampus.name';

  /// Required when creating a school (contract 1.3.0 PlatformSchoolCreate).
  static const Set<String> requiredOnCreate = <String>{
    ProfileFields.name,
    ProfileFields.shortName,
    ProfileFields.contactPhone,
  };
}

/// Form text of a new school: everything empty except the defaults the
/// server would apply (CBSE, Asia/Kolkata), shown so they can be changed.
Map<String, String> newSchoolFormValues() =>
    Map<String, String>.unmodifiable(<String, String>{
      for (final String field in ProfileFields.all) field: '',
      ProfileFields.board: SchoolBoard.CBSE.name,
      ProfileFields.timezone: defaultTimezone,
      for (final String field in CampusFields.address) field: '',
    });

/// Form text of [school]: its profile, and the name and address of its
/// default campus (`''` when it has none).
Map<String, String> platformSchoolFormValues(PlatformSchool school) {
  final Map<String, String> campus = campusFormValues(school.defaultCampus);
  return Map<String, String>.unmodifiable(<String, String>{
    ...profileFormValues(school.profile),
    PlatformSchoolFields.campusName: campus[CampusFields.name]!,
    for (final String field in CampusFields.address) field: campus[field]!,
  });
}

/// The default campus part of [values], keyed as in a campus form.
Map<String, String> _campusValues(
  Map<String, String> values,
) => <String, String>{
  CampusFields.name: values[PlatformSchoolFields.campusName] ?? '',
  for (final String field in CampusFields.address) field: values[field] ?? '',
};

/// Server field errors of the default-campus request, keyed as in the
/// school form (`name` becomes [PlatformSchoolFields.campusName]).
Map<String, String> campusFieldErrorsForSchoolForm(
  Map<String, String> fieldErrors,
) => <String, String>{
  for (final MapEntry<String, String> e in fieldErrors.entries)
    e.key == CampusFields.name ? PlatformSchoolFields.campusName : e.key:
        e.value,
};

/// Client-side errors of the new-school form.
Map<String, String> validateNewSchool(
  Map<String, String> values, {
  required int currentYear,
}) => <String, String>{
  ...validateProfileValues(
    values,
    before: const <String, String>{},
    currentYear: currentYear,
    required: PlatformSchoolFields.requiredOnCreate,
  ),
  ...validateAddress(values, required: requiredSchoolAddressFields),
};

/// Client-side errors of the edit form of [original]: the profile rules
/// (ADR-027) and, when the school has a default campus, the campus name and
/// address rules.
Map<String, String> validateSchoolEdit(
  PlatformSchool original,
  Map<String, String> values, {
  required int currentYear,
}) => <String, String>{
  ...validateProfile(original.profile, values, currentYear: currentYear),
  if (original.defaultCampus != null)
    ...campusFieldErrorsForSchoolForm(
      validateCampus(_campusValues(values), creating: false),
    ),
};

/// `POST /platform/schools` body. Empty optional fields are left out (an
/// empty address field is refused); the phone is sent in E.164 form. Call
/// it with values that pass [validateNewSchool].
PlatformSchoolCreate platformSchoolCreate(Map<String, String> values) {
  String? orNull(String field) {
    final String value = values[field] ?? '';
    return value.isEmpty ? null : value;
  }

  final String? board = orNull(ProfileFields.board);
  final String? managementType = orNull(ProfileFields.managementType);
  return PlatformSchoolCreate((PlatformSchoolCreateBuilder b) {
    b
      ..name = values[ProfileFields.name] ?? ''
      ..shortName = values[ProfileFields.shortName] ?? ''
      ..board = board == null ? null : SchoolBoard.valueOf(board)
      ..managementType = managementType == null
          ? null
          : SchoolManagementType.valueOf(managementType)
      ..affiliationNumber = orNull(ProfileFields.affiliationNumber)
      ..udiseCode = orNull(ProfileFields.udiseCode)
      ..establishedYear = int.tryParse(
        values[ProfileFields.establishedYear] ?? '',
      )
      ..mediumOfInstruction = orNull(ProfileFields.mediumOfInstruction)
      ..contactPhone = phoneToSend(values[ProfileFields.contactPhone] ?? '')
      ..contactEmail = orNull(ProfileFields.contactEmail)
      ..website = orNull(ProfileFields.website)
      ..timezone = orNull(ProfileFields.timezone)
      ..address.line1 = orNull(CampusFields.line1)
      ..address.line2 = orNull(CampusFields.line2)
      ..address.city = orNull(CampusFields.city)
      ..address.district = orNull(CampusFields.district)
      ..address.state = orNull(CampusFields.state)
      ..address.pinCode = orNull(CampusFields.pinCode)
      ..address.mapUrl = orNull(CampusFields.mapUrl);
  });
}

/// Merge patch of the profile part of [values] edited from [original]
/// (same rules as the School Admin's profile patch), or null when no
/// profile field changed.
PlatformSchoolPatch? platformProfilePatch(
  PlatformSchool original,
  Map<String, String> values,
) {
  final SchoolProfilePatch? p = profilePatch(original.profile, values);
  if (p == null) {
    return null;
  }
  return PlatformSchoolPatch(
    (PlatformSchoolPatchBuilder b) => b
      ..version = p.version
      ..name = p.name
      ..shortName = p.shortName
      ..board = p.board
      ..managementType = p.managementType
      ..affiliationNumber = p.affiliationNumber
      ..udiseCode = p.udiseCode
      ..establishedYear = p.establishedYear
      ..mediumOfInstruction = p.mediumOfInstruction
      ..contactPhone = p.contactPhone
      ..contactEmail = p.contactEmail
      ..website = p.website
      ..timezone = p.timezone,
  );
}

/// Merge patch of the default campus name and address, with the campus
/// version, or null when the school has no default campus or nothing
/// changed.
PlatformCampusPatch? platformCampusPatch(
  PlatformSchool original,
  Map<String, String> values,
) {
  final Campus? campus = original.defaultCampus;
  if (campus == null) {
    return null;
  }
  final CampusPatch? p = campusEditPatch(campus, _campusValues(values));
  if (p == null) {
    return null;
  }
  return PlatformCampusPatch((PlatformCampusPatchBuilder b) {
    b
      ..version = p.version
      ..name = p.name;
    final PostalAddressPatch? address = p.address;
    if (address != null) {
      b.address = address.toBuilder();
    }
  });
}

/// Longest status reason the server accepts.
const int statusReasonMaxLength = 500;

/// Error for an optional status [reason]: empty is fine (none is sent);
/// otherwise not only spaces and at most 500 characters. Never trimmed.
String? validateStatusReason(String reason) {
  if (reason.isEmpty) {
    return null;
  }
  if (reason.trim().isEmpty) {
    return Strings.errBlank;
  }
  return reason.length > statusReasonMaxLength
      ? Strings.errMaxLength(statusReasonMaxLength)
      : null;
}

/// Suspends or reactivates [school] ([status] ACTIVE or SUSPENDED), with
/// the optional [reason] (left out when empty).
PlatformSchoolPatch platformStatusPatch(
  PlatformSchool school,
  SchoolStatus status, {
  String reason = '',
}) => PlatformSchoolPatch(
  (PlatformSchoolPatchBuilder b) => b
    ..version = school.profile.version
    ..status = status
    ..statusReason = reason.isEmpty ? null : reason,
);

/// Per-school actions offered in the list.
enum PlatformSchoolAction { edit, suspend, reactivate }

/// The actions for [school] (ADR-028): an ACTIVE school can be suspended, a
/// SUSPENDED one reactivated; a CLOSED school's status cannot change. The
/// server still enforces the rules.
List<PlatformSchoolAction> platformSchoolActions(PlatformSchool school) =>
    <PlatformSchoolAction>[
      PlatformSchoolAction.edit,
      if (school.profile.status == SchoolStatus.ACTIVE)
        PlatformSchoolAction.suspend,
      if (school.profile.status == SchoolStatus.SUSPENDED)
        PlatformSchoolAction.reactivate,
    ];

/// Label of a school status.
String schoolStatusLabel(SchoolStatus status) => switch (status) {
  SchoolStatus.ACTIVE => Strings.statusActive,
  SchoolStatus.SUSPENDED => Strings.statusSuspended,
  SchoolStatus.CLOSED => Strings.statusClosed,
  _ => status.name,
};
