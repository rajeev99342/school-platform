import 'package:school_api_client/school_api_client.dart';

import '../../../core/l10n/strings.dart';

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
