import 'package:school_api_client/school_api_client.dart';

import '../../../core/l10n/strings.dart';
import 'field_rules.dart';

/// Campus form fields, keyed by their request-body path (the server's
/// `fieldErrors[].field`, for example `address.pinCode`).
abstract final class CampusFields {
  static const String code = 'code';
  static const String name = 'name';
  static const String line1 = 'address.line1';
  static const String line2 = 'address.line2';
  static const String city = 'address.city';
  static const String district = 'address.district';
  static const String state = 'address.state';
  static const String pinCode = 'address.pinCode';
  static const String mapUrl = 'address.mapUrl';

  static const List<String> address = <String>[
    line1,
    line2,
    city,
    district,
    state,
    pinCode,
    mapUrl,
  ];

  static const List<String> all = <String>[code, name, ...address];
}

/// Form text of [campus] (`''` for unset), or of a new campus when null.
Map<String, String> campusFormValues(Campus? campus) {
  final PostalAddress? a = campus?.address;
  return Map<String, String>.unmodifiable(<String, String>{
    CampusFields.code: campus?.code ?? '',
    CampusFields.name: campus?.name ?? '',
    CampusFields.line1: a?.line1 ?? '',
    CampusFields.line2: a?.line2 ?? '',
    CampusFields.city: a?.city ?? '',
    CampusFields.district: a?.district ?? '',
    CampusFields.state: a?.state ?? '',
    CampusFields.pinCode: a?.pinCode ?? '',
    CampusFields.mapUrl: a?.mapUrl ?? '',
  });
}

/// Client-side errors for a campus form. The code is checked only when
/// [creating] (it is read-only afterwards).
Map<String, String> validateCampus(
  Map<String, String> values, {
  required bool creating,
}) {
  final Map<String, String> errors = <String, String>{};
  String v(String field) => values[field] ?? '';
  void check(String field, String? error) {
    if (error != null) {
      errors[field] = error;
    }
  }

  if (creating) {
    check(
      CampusFields.code,
      v(CampusFields.code).isEmpty
          ? Strings.errRequired
          : FieldRules.campusCode(v(CampusFields.code)),
    );
  }
  check(
    CampusFields.name,
    v(CampusFields.name).isEmpty
        ? Strings.errRequired
        : FieldRules.text(v(CampusFields.name), max: 160),
  );
  for (final (String field, String? Function(String) rule)
      in <(String, String? Function(String))>[
        (CampusFields.line1, (String s) => FieldRules.text(s, max: 200)),
        (CampusFields.line2, (String s) => FieldRules.text(s, max: 200)),
        (CampusFields.city, (String s) => FieldRules.text(s, max: 100)),
        (CampusFields.district, (String s) => FieldRules.text(s, max: 100)),
        (CampusFields.pinCode, FieldRules.pinCode),
        (CampusFields.mapUrl, FieldRules.mapUrl),
      ]) {
    check(field, v(field).isEmpty ? null : rule(v(field)));
  }
  return errors;
}

/// `POST /campuses` body. Empty address fields are left out (an empty
/// string is refused on create).
CampusCreate campusCreate(
  Map<String, String> values, {
  bool isDefault = false,
}) {
  String? orNull(String field) {
    final String value = values[field] ?? '';
    return value.isEmpty ? null : value;
  }

  return CampusCreate((CampusCreateBuilder b) {
    b
      ..code = values[CampusFields.code] ?? ''
      ..name = values[CampusFields.name] ?? ''
      ..address.line1 = orNull(CampusFields.line1)
      ..address.line2 = orNull(CampusFields.line2)
      ..address.city = orNull(CampusFields.city)
      ..address.district = orNull(CampusFields.district)
      ..address.state = orNull(CampusFields.state)
      ..address.pinCode = orNull(CampusFields.pinCode)
      ..address.mapUrl = orNull(CampusFields.mapUrl)
      ..isDefault = isDefault ? true : null;
  });
}

/// Merge patch of the name and address of [original]: `version` plus only
/// the changed fields (an emptied address field is sent as `""`), or null
/// when nothing changed.
CampusPatch? campusEditPatch(Campus original, Map<String, String> values) {
  final Map<String, String> before = campusFormValues(original);
  String? changed(String field) {
    final String value = values[field] ?? '';
    return value == before[field] ? null : value;
  }

  final String? name = changed(CampusFields.name);
  final Map<String, String> address = <String, String>{
    for (final String field in CampusFields.address)
      if (changed(field) case final String value) field: value,
  };
  if ((name == null || name.isEmpty) && address.isEmpty) {
    return null;
  }
  return CampusPatch((CampusPatchBuilder b) {
    b
      ..version = original.version
      ..name = name == null || name.isEmpty ? null : name;
    if (address.isNotEmpty) {
      b.address = PostalAddressPatchBuilder()
        ..line1 = address[CampusFields.line1]
        ..line2 = address[CampusFields.line2]
        ..city = address[CampusFields.city]
        ..district = address[CampusFields.district]
        ..state = address[CampusFields.state]
        ..pinCode = address[CampusFields.pinCode]
        ..mapUrl = address[CampusFields.mapUrl];
    }
  });
}

/// Makes [campus] the default.
CampusPatch makeDefaultPatch(Campus campus) => CampusPatch(
  (CampusPatchBuilder b) => b
    ..version = campus.version
    ..isDefault = true,
);

/// Deactivates or reactivates [campus].
CampusPatch statusPatch(Campus campus, CampusStatus status) => CampusPatch(
  (CampusPatchBuilder b) => b
    ..version = campus.version
    ..status = status,
);

/// Per-campus actions offered in the list.
enum CampusAction { edit, makeDefault, deactivate, reactivate }

/// The actions that can succeed for [campus] (ADR-027 state rules): only
/// an ACTIVE non-default campus can become the default or be deactivated
/// (the default is always the last ACTIVE campus to remain); an INACTIVE
/// one can be reactivated. The server still enforces the rules.
List<CampusAction> campusActions(Campus campus) {
  final bool active = campus.status == CampusStatus.ACTIVE;
  return <CampusAction>[
    CampusAction.edit,
    if (active && !campus.isDefault) ...<CampusAction>[
      CampusAction.makeDefault,
      CampusAction.deactivate,
    ],
    if (!active) CampusAction.reactivate,
  ];
}

/// The message for a `CAMPUS_STATE_CONFLICT` on [patch] of [campus], chosen
/// from the attempted change and the campus state the client knows
/// ([campuses] is the last loaded list). The server's `detail` is never
/// shown (ADR-022).
String campusStateConflictMessage({
  required Campus campus,
  required CampusPatch patch,
  required Iterable<Campus> campuses,
}) {
  if (patch.status == CampusStatus.INACTIVE) {
    if (campus.isDefault) {
      return Strings.errCampusDefaultDeactivate;
    }
    final bool otherActive = campuses.any(
      (Campus c) => c.id != campus.id && c.status == CampusStatus.ACTIVE,
    );
    return otherActive
        ? Strings.errCampusStateConflict
        : Strings.errCampusLastActive;
  }
  if (patch.isDefault == true && campus.status != CampusStatus.ACTIVE) {
    return Strings.errCampusInactiveDefault;
  }
  if (patch.isDefault == false && campus.isDefault) {
    return Strings.errCampusUnsetDefault;
  }
  return Strings.errCampusStateConflict;
}
