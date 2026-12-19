/// Route table of the app (ADR-022). The school id is never part of a path.
abstract final class AppRoutes {
  static const String splash = '/splash';
  static const String signIn = '/sign-in';
  static const String authCallback = '/auth/callback';
  static const String accountBlocked = '/account-blocked';
  static const String noSchoolAccess = '/no-school-access';
  static const String error = '/error';
  static const String notAvailable = '/not-available';
  static const String selectSchool = '/select-school';
  static const String platform = '/platform';

  /// Role route groups.
  static const String admin = '/admin';
  static const String principal = '/principal';
  static const String teacher = '/teacher';
  static const String staff = '/staff';
  static const String student = '/student';
  static const String parent = '/parent';

  static const List<String> roleGroups = <String>[
    admin,
    principal,
    teacher,
    staff,
    student,
    parent,
  ];

  static const String accountSegment = 'account';

  static String accountOf(String group) => '$group/$accountSegment';

  /// The School page (profile and campuses, ADR-027).
  static const String schoolSegment = 'school';

  static String schoolOf(String group) => '$group/$schoolSegment';

  /// Groups that have the School page. UX only: the backend authorizes
  /// every request.
  static const Set<String> schoolPageGroups = <String>{admin, principal};

  /// The Academic structure page (years, grades, sections, subjects,
  /// ADR-030): read-only views for Principal and teachers, writes for the
  /// School Admin (decided by the view model, UX only).
  static const String academicsSegment = 'academics';

  static String academicsOf(String group) => '$group/$academicsSegment';

  static const Set<String> academicsPageGroups = <String>{
    admin,
    principal,
    teacher,
  };

  /// The feature pages of [group] (beyond its home), as full paths.
  static List<String> pagesOf(String group) => <String>[
    accountOf(group),
    if (schoolPageGroups.contains(group)) schoolOf(group),
    if (academicsPageGroups.contains(group)) academicsOf(group),
  ];

  /// Pages that are shown by the guards themselves (never a pending
  /// location).
  static const Set<String> gates = <String>{
    splash,
    signIn,
    authCallback,
    accountBlocked,
    noSchoolAccess,
    error,
    notAvailable,
  };

  /// Every protected path of the route table.
  static final Set<String> protectedPaths = <String>{
    selectSchool,
    platform,
    for (final String group in roleGroups) ...<String>[
      group,
      ...pagesOf(group),
    ],
  };

  /// Query parameter of [selectSchool] that pre-selects a school (only via
  /// `ActiveSchoolController.select`, only when `/me` lists it).
  static const String schoolIdParam = 'schoolId';
}

/// Validates a location to keep for after sign-in. Only an internal,
/// relative path from the route table is kept (no open redirect): no
/// scheme, authority, backslash, `..` segment or fragment, and only the
/// `schoolId` query parameter on `/select-school`. Returns the normalized
/// location or null.
String? sanitizePendingLocation(String? raw) {
  if (raw == null || raw.isEmpty || raw.length > 256) {
    return null;
  }
  if (!raw.startsWith('/') ||
      raw.startsWith('//') ||
      raw.contains(r'\') ||
      raw.contains('#') ||
      raw.contains('..') ||
      raw.codeUnits.any((int c) => c < 0x21 || c > 0x7e)) {
    return null;
  }
  final Uri? uri = Uri.tryParse(raw);
  if (uri == null || uri.hasScheme || uri.hasAuthority) {
    return null;
  }
  final String path = uri.path;
  if (!AppRoutes.protectedPaths.contains(path)) {
    return null;
  }
  if (!uri.hasQuery) {
    return path;
  }
  final Map<String, List<String>> query = uri.queryParametersAll;
  if (path != AppRoutes.selectSchool ||
      query.length != 1 ||
      query[AppRoutes.schoolIdParam]?.length != 1) {
    return null;
  }
  final String id = query[AppRoutes.schoolIdParam]!.single;
  if (!RegExp(r'^[1-9][0-9]{0,15}$').hasMatch(id)) {
    return null;
  }
  return '$path?${AppRoutes.schoolIdParam}=$id';
}
