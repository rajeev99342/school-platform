import 'package:flutter_test/flutter_test.dart';
import 'package:school_platform/app/role_navigation.dart';
import 'package:school_platform/app/route_guards.dart';
import 'package:school_platform/app/routes.dart';

void main() {
  const GuardSnapshot restoring = GuardSnapshot(
    session: SessionPhase.restoring,
  );
  const GuardSnapshot signedOut = GuardSnapshot(
    session: SessionPhase.signedOut,
  );
  const GuardSnapshot meLoading = GuardSnapshot(session: SessionPhase.signedIn);
  const GuardSnapshot inactive = GuardSnapshot(
    session: SessionPhase.signedIn,
    me: MePhase.accountInactive,
  );
  const GuardSnapshot meFailed = GuardSnapshot(
    session: SessionPhase.signedIn,
    me: MePhase.failed,
  );
  const GuardSnapshot platformAdmin = GuardSnapshot(
    session: SessionPhase.signedIn,
    me: MePhase.ready,
    platformAdmin: true,
  );
  const GuardSnapshot noMembership = GuardSnapshot(
    session: SessionPhase.signedIn,
    me: MePhase.ready,
  );
  const GuardSnapshot noSelection = GuardSnapshot(
    session: SessionPhase.signedIn,
    me: MePhase.ready,
    membershipCount: 2,
  );
  GuardSnapshot inSchool(String role, {int memberships = 2}) => GuardSnapshot(
    session: SessionPhase.signedIn,
    me: MePhase.ready,
    membershipCount: memberships,
    activeSchoolId: 1,
    activeRole: role,
  );

  final List<String> locations = <String>[
    '/',
    ...AppRoutes.gates,
    ...AppRoutes.protectedPaths,
    '/select-school?schoolId=2',
    '/unknown',
  ];

  String? go(String location, GuardSnapshot s, {String? pending}) =>
      redirectFor(Uri.parse(location), s, pending: pending);

  /// Where the user ends up (applying the redirect once).
  String land(String location, GuardSnapshot s, {String? pending}) =>
      go(location, s, pending: pending) ?? location;

  final Map<String, (GuardSnapshot, String)> gateCases =
      <String, (GuardSnapshot, String)>{
        'restoring': (restoring, AppRoutes.splash),
        'signed out': (signedOut, AppRoutes.signIn),
        '/me loading': (meLoading, AppRoutes.splash),
        'ACCOUNT_INACTIVE': (inactive, AppRoutes.accountBlocked),
        '/me error': (meFailed, AppRoutes.error),
        'platform admin': (platformAdmin, AppRoutes.platform),
        'no membership': (noMembership, AppRoutes.noSchoolAccess),
      };

  gateCases.forEach((String name, (GuardSnapshot, String) c) {
    test('$name: every location lands on ${c.$2}', () {
      for (final String location in locations) {
        expect(Uri.parse(land(location, c.$1)).path, c.$2, reason: location);
      }
      expect(go(c.$2, c.$1), isNull);
    });
  });

  test('no active school: picker (keeps the deep-link query)', () {
    for (final String location in locations) {
      expect(
        Uri.parse(land(location, noSelection)).path,
        AppRoutes.selectSchool,
        reason: location,
      );
    }
    expect(go('/select-school?schoolId=2', noSelection), isNull);
  });

  for (final MapEntry<String, String> role in roleRouteGroups.entries) {
    test('${role.key}: only its own group; everything else goes home', () {
      final GuardSnapshot s = inSchool(role.key);
      final String home = role.value;
      for (final String location in locations) {
        final String path = Uri.parse(location).path;
        final bool own = path == home || AppRoutes.pagesOf(home).contains(path);
        final bool picker = path == AppRoutes.selectSchool;
        final String expected = own || picker ? path : home;
        expect(Uri.parse(land(location, s)).path, expected, reason: location);
      }
    });
  }

  test('School page: /admin and /principal only (UX only, ADR-027)', () {
    expect(go('/admin/school', inSchool('SCHOOL_ADMIN')), isNull);
    expect(go('/principal/school', inSchool('PRINCIPAL')), isNull);
    expect(go('/admin/school', inSchool('PRINCIPAL')), '/principal');
    for (final String role in <String>[
      'TEACHER',
      'NON_TEACHING_STAFF',
      'STUDENT',
      'PARENT',
    ]) {
      final String home = roleRouteGroups[role]!;
      expect(go('/admin/school', inSchool(role)), home, reason: role);
      expect(go('$home/school', inSchool(role)), home, reason: role);
    }
  });

  test('Academics page: admin, principal and teacher only (UX only, '
      'ADR-030)', () {
    expect(go('/admin/academics', inSchool('SCHOOL_ADMIN')), isNull);
    expect(go('/principal/academics', inSchool('PRINCIPAL')), isNull);
    expect(go('/teacher/academics', inSchool('TEACHER')), isNull);
    expect(go('/admin/academics', inSchool('TEACHER')), '/teacher');
    for (final String role in <String>[
      'NON_TEACHING_STAFF',
      'STUDENT',
      'PARENT',
    ]) {
      final String home = roleRouteGroups[role]!;
      expect(go('$home/academics', inSchool(role)), home, reason: role);
    }
    expect(sanitizePendingLocation('/teacher/academics'), '/teacher/academics');
    expect(sanitizePendingLocation('/parent/academics'), isNull);
    expect(
      navItemsFor('/teacher').map((RoleNavItem i) => i.path),
      contains('/teacher/academics'),
    );
    expect(
      navItemsFor('/parent').map((RoleNavItem i) => i.path),
      isNot(contains('/parent/academics')),
    );
  });

  test('role mismatch: TEACHER at /parent and /admin goes to /teacher', () {
    expect(go('/parent', inSchool('TEACHER')), '/teacher');
    expect(go('/admin/account', inSchool('TEACHER')), '/teacher');
    expect(go('/platform', inSchool('TEACHER')), '/teacher');
  });

  test('single membership: the picker is skipped', () {
    expect(
      go('/select-school', inSchool('TEACHER', memberships: 1)),
      '/teacher',
    );
  });

  test('pending location is honoured only when valid and allowed', () {
    final GuardSnapshot teacher = inSchool('TEACHER');
    expect(
      go('/splash', teacher, pending: '/teacher/account'),
      '/teacher/account',
    );
    expect(go('/sign-in', teacher, pending: '/parent'), '/teacher');
    for (final String evil in <String>[
      'https://evil.example',
      '//evil.example/teacher',
      'javascript:alert(1)',
      r'/\evil.example',
      '/teacher/../admin',
      '/teacher#x',
      '/teacher?next=https://evil.example',
      'teacher',
    ]) {
      expect(go('/splash', teacher, pending: evil), '/teacher', reason: evil);
    }
  });

  test('sanitizePendingLocation', () {
    expect(sanitizePendingLocation('/teacher'), '/teacher');
    expect(sanitizePendingLocation('/teacher/account'), '/teacher/account');
    expect(sanitizePendingLocation('/admin/school'), '/admin/school');
    expect(sanitizePendingLocation('/principal/school'), '/principal/school');
    expect(
      sanitizePendingLocation('/select-school?schoolId=12'),
      '/select-school?schoolId=12',
    );
    for (final String? bad in <String?>[
      null,
      '',
      '/',
      '/sign-in',
      '/splash',
      '/auth/callback',
      '/unknown',
      'https://evil.example/teacher',
      '//evil.example',
      'javascript:alert(1)',
      '/select-school?schoolId=01',
      '/select-school?schoolId=-1',
      '/select-school?schoolId=1&x=2',
      '/teacher?schoolId=1',
      '/teacher/school',
      '/parent/school',
      '/admin/school?campusId=1',
      '/teacher%2F..%2Fadmin',
      '/teacher\u0000',
    ]) {
      expect(sanitizePendingLocation(bad), isNull, reason: '$bad');
    }
  });

  test('pending is remembered before sign-in, not after explicit sign-out', () {
    expect(pendingLocationFor(Uri.parse('/teacher'), signedOut), '/teacher');
    expect(pendingLocationFor(Uri.parse('/teacher'), restoring), '/teacher');
    expect(
      pendingLocationFor(
        Uri.parse('/teacher'),
        const GuardSnapshot(
          session: SessionPhase.signedOut,
          explicitSignOut: true,
        ),
      ),
      isNull,
    );
    expect(pendingLocationFor(Uri.parse('/sign-in'), signedOut), isNull);
    expect(
      pendingLocationFor(Uri.parse('/teacher'), inSchool('TEACHER')),
      isNull,
    );
  });

  test('platform admin never reaches a school shell', () {
    for (final String group in AppRoutes.roleGroups) {
      expect(go(group, platformAdmin), AppRoutes.platform);
      expect(go('/select-school', platformAdmin), AppRoutes.platform);
    }
  });
}
