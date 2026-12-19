import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:school_platform/features/sign_in/presentation/splash_screen.dart';
import 'package:school_platform/app/app_router.dart';
import 'package:school_platform/app/school_platform_app.dart';
import 'package:school_platform/core/auth/auth_controller.dart';
import 'package:school_platform/core/auth/auth_state.dart';
import 'package:school_platform/core/l10n/strings.dart';
import 'package:school_platform/core/network/api_client_provider.dart';
import 'package:school_platform/core/tenancy/active_school_controller.dart';

import '../support/academic_fixtures.dart';
import '../support/fake_http_adapter.dart';
import '../support/platform_fixtures.dart';
import '../support/school_fixtures.dart';
import '../support/test_container.dart';

/// Fake API: `/me` from [me]; school-scoped calls answered by [school].
class FakeApi {
  FakeApi(this.me);

  CannedResponse me;
  CannedResponse Function(RequestOptions r)? school;

  /// Holds `/me` responses until completed.
  Completer<void>? meGate;

  Future<CannedResponse> handle(RequestOptions r) async {
    if (r.uri.path.endsWith('/me')) {
      final Completer<void>? gate = meGate;
      if (gate != null) {
        await gate.future;
      }
      return me;
    }
    return school?.call(r) ?? const CannedResponse(200, <String, Object?>{});
  }
}

class AppUnderTest {
  AppUnderTest(this.tester, this.harness);

  final WidgetTester tester;
  final TestHarness harness;

  ProviderContainer get container =>
      ProviderScope.containerOf(tester.element(find.byType(SchoolPlatformApp)));

  GoRouter get router => container.read(appRouterProvider);

  String get location =>
      router.routerDelegate.currentConfiguration.uri.toString();

  int get meCalls => harness.adapter.requestsTo('/me').length;

  Future<void> settleFrames([int frames = 40]) async {
    for (int i = 0; i < frames; i++) {
      await tester.pump(const Duration(milliseconds: 20));
    }
  }

  Future<void> signIn() async {
    await tester.tap(find.byKey(const Key('sign-in-button')));
    await settleFrames();
  }

  Future<void> go(String location) async {
    router.go(location);
    await settleFrames();
  }
}

Future<AppUnderTest> pumpApp(
  WidgetTester tester,
  FakeApi api, {
  Size size = const Size(400, 800),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final TestHarness harness = TestHarness(
    adapter: FakeHttpAdapter(<CannedResponse>[], handler: api.handle),
  );
  await tester.pumpWidget(
    ProviderScope(
      retry: (_, _) => null,
      overrides: harness.overrides,
      child: const SchoolPlatformApp(),
    ),
  );
  final AppUnderTest app = AppUnderTest(tester, harness);
  await app.settleFrames();
  return app;
}

CannedResponse meOf(
  List<Map<String, Object?>> memberships, {
  bool platformAdmin = false,
}) => CannedResponse(
  200,
  currentUserJson(memberships: memberships, platformAdmin: platformAdmin),
);

void main() {
  final Map<String, Object?> alpha = membershipJson(1, 'Alpha School');
  final Map<String, Object?> beta = membershipJson(2, 'Beta School', <String>[
    'PRINCIPAL',
  ]);

  testWidgets('sign-in button calls the OIDC client; a teacher with one '
      'school lands on /teacher with Home and Account', (
    WidgetTester tester,
  ) async {
    final AppUnderTest app = await pumpApp(
      tester,
      FakeApi(meOf(<Map<String, Object?>>[alpha])),
    );
    expect(app.location, '/sign-in');
    expect(find.text(Strings.signIn), findsOneWidget);
    expect(find.byType(EditableText), findsNothing); // No password field.

    await app.signIn();

    expect(app.harness.oidc.signInCalls, 1);
    expect(app.location, '/teacher');
    expect(find.text('Alpha School'), findsWidgets);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text(Strings.home), findsOneWidget);
    expect(find.text(Strings.account), findsOneWidget);
    expect(app.meCalls, 1);
  });

  testWidgets('a deep link opened while signed out is honoured after '
      'sign-in', (WidgetTester tester) async {
    final AppUnderTest app = await pumpApp(
      tester,
      FakeApi(meOf(<Map<String, Object?>>[alpha])),
    );
    await app.go('/teacher/account');
    expect(app.location, '/sign-in');

    await app.signIn();

    expect(app.location, '/teacher/account');
  });

  testWidgets('no membership: Q-ONB-7 text, sign-out only, no school names', (
    WidgetTester tester,
  ) async {
    final AppUnderTest app = await pumpApp(
      tester,
      FakeApi(meOf(<Map<String, Object?>>[])),
    );
    await app.signIn();

    expect(app.location, '/no-school-access');
    expect(find.text(Strings.noSchoolBody), findsOneWidget);
    expect(find.text(Strings.signOut), findsOneWidget);
    expect(find.textContaining('Alpha'), findsNothing);
  });

  testWidgets('platform admin never reaches a school shell', (
    WidgetTester tester,
  ) async {
    final AppUnderTest app = await pumpApp(
      tester,
      FakeApi(meOf(<Map<String, Object?>>[alpha], platformAdmin: true)),
    );
    await app.signIn();
    expect(app.location, '/platform');
    expect(find.text(Strings.platformTitle), findsOneWidget);

    for (final String target in <String>[
      '/teacher',
      '/admin',
      '/select-school',
      '/select-school?schoolId=1',
    ]) {
      await app.go(target);
      expect(app.location, '/platform', reason: target);
    }
    expect(find.text('Alpha School'), findsNothing);
    expect(find.byType(NavigationBar), findsNothing);
  });

  testWidgets('platform admin home is the school list; platform requests '
      'never carry X-School-Id; a school is suspended with a reason', (
    WidgetTester tester,
  ) async {
    Map<String, Object?> school = platformSchoolJson(name: 'Gamma School');
    final FakeApi api = FakeApi(
      meOf(<Map<String, Object?>>[alpha], platformAdmin: true),
    );
    api.school = (RequestOptions r) {
      if (r.method == 'PATCH' && r.uri.path.endsWith('/platform/schools/1')) {
        school = platformSchoolJson(
          name: 'Gamma School',
          status: 'SUSPENDED',
          version: 4,
        );
        return CannedResponse(200, school);
      }
      if (r.uri.path.endsWith('/platform/schools')) {
        return CannedResponse(
          200,
          platformPageJson(<Map<String, Object?>>[school]),
        );
      }
      return const CannedResponse(404, <String, Object?>{});
    };
    final AppUnderTest app = await pumpApp(
      tester,
      api,
      size: const Size(1200, 1000),
    );
    await app.signIn();
    expect(app.location, '/platform');
    expect(find.text('Gamma School'), findsOneWidget);
    expect(find.text('Alpha School'), findsNothing);

    await tester.tap(find.byKey(const Key('school-menu-1')));
    await app.settleFrames();
    await tester.tap(find.byKey(const Key('school-action-suspend')));
    await app.settleFrames();
    await tester.enterText(
      find.byKey(const Key('status-reason')),
      'Contract ended',
    );
    await tester.tap(find.byKey(const Key('status-confirm')));
    await app.settleFrames();

    expect(app.location, '/platform');
    expect(find.text(Strings.statusSuspended), findsOneWidget);
    final List<RequestOptions> platform = app.harness.adapter.requests
        .where((RequestOptions r) => r.uri.path.contains('/platform/'))
        .toList();
    expect(
      platform.map((RequestOptions r) => r.method),
      containsAll(<String>['GET', 'PATCH']),
    );
    for (final RequestOptions r in platform) {
      expect(
        r.headers.keys.any((String k) => k.toLowerCase() == 'x-school-id'),
        isFalse,
        reason: '${r.method} ${r.uri.path}',
      );
    }
    final String body =
        app.harness.adapter.bodies[app.harness.adapter.requests.indexWhere(
          (RequestOptions r) => r.method == 'PATCH',
        )]!;
    expect(body, contains('"statusReason":"Contract ended"'));
    expect(body, contains('"status":"SUSPENDED"'));
  });

  testWidgets('ACCOUNT_INACTIVE: generic screen, sign-out only, /me called '
      'once', (WidgetTester tester) async {
    final AppUnderTest app = await pumpApp(
      tester,
      FakeApi(
        CannedResponse(
          403,
          problemJson(403, 'ACCOUNT_INACTIVE', detail: 'User is LOCKED'),
        ),
      ),
    );
    await app.signIn();
    await app.settleFrames(50);

    expect(app.location, '/account-blocked');
    expect(find.text(Strings.accountBlockedTitle), findsOneWidget);
    expect(
      find.textContaining(RegExp('lock|disabl', caseSensitive: false)),
      findsNothing,
    );
    expect(find.byType(FilledButton), findsNothing); // No retry.
    expect(find.text(Strings.signOut), findsOneWidget);
    expect(app.meCalls, 1);
  });

  testWidgets('malicious problem detail is never rendered; unknown code -> '
      'generic message', (WidgetTester tester) async {
    final AppUnderTest app = await pumpApp(
      tester,
      FakeApi(
        const CannedResponse(500, <String, Object?>{
          'type': 'about:blank',
          'title': 'Evil <b>title</b>',
          'status': 500,
          'code': 'SOMETHING_NEW',
          'detail': '<script>alert(1)</script> java.lang.NullPointerException',
        }),
      ),
    );
    await app.signIn();

    expect(app.location, '/error');
    expect(
      find.text('Something went wrong. Please try again.'),
      findsOneWidget,
    );
    expect(find.textContaining('script'), findsNothing);
    expect(find.textContaining('Evil'), findsNothing);
    expect(find.textContaining('Exception'), findsNothing);
    expect(app.meCalls, 1);

    // Retry is manual.
    await tester.tap(find.byKey(const Key('retry-button')));
    await app.settleFrames();
    expect(app.meCalls, 2);
  });

  testWidgets('school switcher lists only /me schools; switching refreshes '
      '/me and the home page', (WidgetTester tester) async {
    final AppUnderTest app = await pumpApp(
      tester,
      FakeApi(meOf(<Map<String, Object?>>[alpha, beta])),
    );
    await app.signIn();
    expect(app.location, '/select-school');
    expect(find.byType(ListTile), findsNWidgets(2));
    expect(find.text('Alpha School'), findsOneWidget);
    expect(find.text('Beta School'), findsOneWidget);

    await tester.tap(find.text('Alpha School'));
    await app.settleFrames();
    expect(app.location, '/teacher');
    expect(
      tester.widget<Text>(find.byKey(const Key('home-school-name'))).data,
      'Alpha School',
    );
    final int before = app.meCalls;

    await tester.tap(find.byKey(const Key('school-switcher')));
    await app.settleFrames();
    expect(find.byType(CheckedPopupMenuItem<int>), findsNWidgets(2));
    await tester.tap(
      find.widgetWithText(CheckedPopupMenuItem<int>, 'Beta School'),
    );
    await app.settleFrames();

    expect(app.meCalls, before + 1);
    expect(app.location, '/principal');
    expect(
      tester.widget<Text>(find.byKey(const Key('home-school-name'))).data,
      'Beta School',
    );
  });

  testWidgets('role switcher for TEACHER + PARENT', (
    WidgetTester tester,
  ) async {
    final AppUnderTest app = await pumpApp(
      tester,
      FakeApi(
        meOf(<Map<String, Object?>>[
          membershipJson(1, 'Alpha School', <String>['PARENT', 'TEACHER']),
        ]),
      ),
    );
    await app.signIn();
    expect(app.location, '/teacher'); // Catalogue order: TEACHER first.

    await tester.tap(find.byKey(const Key('role-switcher')));
    await app.settleFrames();
    await tester.tap(
      find.widgetWithText(CheckedPopupMenuItem<String>, 'Parent'),
    );
    await app.settleFrames();

    expect(app.location, '/parent');
    expect(
      tester.widget<Text>(find.byKey(const Key('home-role'))).data,
      'Parent',
    );
    await app.go('/teacher');
    expect(app.location, '/parent'); // Role mismatch goes to the active role.
  });

  for (final MapEntry<String, String> role in <String, String>{
    'SCHOOL_ADMIN': '/admin',
    'PRINCIPAL': '/principal',
    'TEACHER': '/teacher',
    'NON_TEACHING_STAFF': '/staff',
    'STUDENT': '/student',
    'PARENT': '/parent',
  }.entries) {
    testWidgets('shell navigation for ${role.key}', (
      WidgetTester tester,
    ) async {
      final AppUnderTest app = await pumpApp(
        tester,
        FakeApi(
          meOf(<Map<String, Object?>>[
            membershipJson(1, 'Alpha School', <String>[role.key]),
          ]),
        ),
        size: const Size(1200, 800),
      );
      await app.signIn();
      expect(app.location, role.value);
      expect(find.byType(NavigationRail), findsOneWidget);
      expect(find.byKey(const Key('role-switcher')), findsNothing);
      expect(find.byKey(const Key('school-switcher')), findsNothing);
      // The School item is in /admin and /principal only (AC 14, AC 15).
      final bool hasSchool =
          role.key == 'SCHOOL_ADMIN' || role.key == 'PRINCIPAL';
      expect(
        find.widgetWithText(NavigationRail, Strings.school),
        hasSchool ? findsOneWidget : findsNothing,
      );

      await tester.tap(find.text(Strings.account));
      await app.settleFrames();
      expect(app.location, '${role.value}/account');
      expect(find.byKey(const Key('shell-sign-out')), findsOneWidget);
    });
  }

  group('School page (M2-01)', () {
    CannedResponse schoolApi(RequestOptions r) {
      if (r.uri.path.endsWith('/school/profile')) {
        return CannedResponse(200, profileJson());
      }
      if (r.uri.path.endsWith('/campuses')) {
        return CannedResponse(
          200,
          campusPageJson(<Map<String, Object?>>[campusJson()]),
        );
      }
      return const CannedResponse(404, <String, Object?>{});
    }

    for (final MapEntry<String, String> role in <String, String>{
      'SCHOOL_ADMIN': '/admin',
      'PRINCIPAL': '/principal',
    }.entries) {
      testWidgets('${role.key}: School nav item opens the profile with edit '
          'controls; requests carry X-School-Id', (WidgetTester tester) async {
        final FakeApi api = FakeApi(
          meOf(<Map<String, Object?>>[
            membershipJson(1, 'Alpha School', <String>[role.key]),
          ]),
        )..school = schoolApi;
        final AppUnderTest app = await pumpApp(
          tester,
          api,
          size: const Size(1200, 1000),
        );
        await app.signIn();
        expect(
          find.widgetWithText(NavigationRail, Strings.school),
          findsOneWidget,
        );

        await tester.tap(find.text(Strings.school));
        await app.settleFrames();

        expect(app.location, '${role.value}/school');
        expect(find.text('Synthetic Public School'), findsOneWidget);
        expect(find.byKey(const Key('campus-tile-10')), findsOneWidget);
        expect(find.byKey(const Key('school-edit')), findsOneWidget);
        expect(find.byKey(const Key('add-campus')), findsOneWidget);
        for (final String path in <String>['/school/profile', '/campuses']) {
          final RequestOptions r = app.harness.adapter.requestsTo(path).last;
          expect(r.headers['X-School-Id'], 1, reason: path);
        }
      });
    }

    for (final String role in <String>[
      'TEACHER',
      'NON_TEACHING_STAFF',
      'STUDENT',
      'PARENT',
    ]) {
      testWidgets('$role: no School item; School links go home', (
        WidgetTester tester,
      ) async {
        final FakeApi api = FakeApi(
          meOf(<Map<String, Object?>>[
            membershipJson(1, 'Alpha School', <String>[role]),
          ]),
        )..school = schoolApi;
        final AppUnderTest app = await pumpApp(tester, api);
        await app.signIn();
        final String home = app.location;
        expect(find.text(Strings.school), findsNothing);

        for (final String target in <String>[
          '/admin/school',
          '/principal/school',
          '$home/school',
        ]) {
          await app.go(target);
          expect(app.location, home, reason: target);
        }
        expect(app.harness.adapter.requestsTo('/school/profile'), isEmpty);
      });
    }

    testWidgets('PRINCIPAL sets the permanent school code (M2-01b): '
        'warning, POST with X-School-Id, then Permanent', (
      WidgetTester tester,
    ) async {
      Map<String, Object?> profile = profileJson(code: 'TMP-23456789');
      final FakeApi api = FakeApi(
        meOf(<Map<String, Object?>>[
          membershipJson(1, 'Alpha School', <String>['PRINCIPAL']),
        ]),
      );
      api.school = (RequestOptions r) {
        if (r.method == 'POST' &&
            r.uri.path.endsWith('/school/code-finalization')) {
          profile = profileJson(
            version: 4,
            code: 'ALPHA-BLR',
            codeFinalizedAt: '2026-12-18T12:00:00Z',
          );
          return CannedResponse(200, profile);
        }
        if (r.uri.path.endsWith('/school/profile')) {
          return CannedResponse(200, profile);
        }
        return schoolApi(r);
      };
      final AppUnderTest app = await pumpApp(
        tester,
        api,
        size: const Size(1200, 1000),
      );
      await app.signIn();
      await app.go('/principal/school');
      expect(find.text(Strings.codeTemporary), findsOneWidget);

      await tester.tap(find.byKey(const Key('school-code-set')));
      await app.settleFrames();
      await tester.enterText(
        find.byKey(const Key('school-code-field')),
        'alpha-blr',
      );
      await tester.pump();
      await tester.tap(find.byKey(const Key('school-code-continue')));
      await app.settleFrames();
      expect(find.text(Strings.confirmSchoolCodeTitle), findsOneWidget);
      expect(
        find.text(Strings.confirmSchoolCodeBody('ALPHA-BLR')),
        findsOneWidget,
      );
      expect(
        app.harness.adapter.requestsTo('/school/code-finalization'),
        isEmpty,
      );

      await tester.tap(find.byKey(const Key('school-code-confirm')));
      await app.settleFrames();

      final RequestOptions post = app.harness.adapter
          .requestsTo('/school/code-finalization')
          .single;
      expect(post.method, 'POST');
      expect(post.headers['X-School-Id'], 1);
      final String? body = app
          .harness
          .adapter
          .bodies[app.harness.adapter.requests.indexOf(post)];
      expect(jsonDecode(body!), <String, Object?>{
        'code': 'ALPHA-BLR',
        'version': 3,
      });
      expect(find.text('ALPHA-BLR'), findsOneWidget);
      expect(find.text('Permanent since 18 Dec 2026'), findsOneWidget);
      expect(find.byKey(const Key('school-code-set')), findsNothing);
    });

    testWidgets('SCHOOL_ADMIN does not see Set school code; the hint '
        'names the Principal', (WidgetTester tester) async {
      final FakeApi api = FakeApi(
        meOf(<Map<String, Object?>>[
          membershipJson(1, 'Alpha School', <String>['SCHOOL_ADMIN']),
        ]),
      )..school = schoolApi;
      final AppUnderTest app = await pumpApp(
        tester,
        api,
        size: const Size(1200, 1000),
      );
      await app.signIn();
      await app.go('/admin/school');
      expect(find.byKey(const Key('school-edit')), findsOneWidget);
      expect(find.byKey(const Key('school-code-set')), findsNothing);
      expect(find.text(Strings.schoolCodeFinalizerHint), findsOneWidget);
    });

    testWidgets('a School deep link is honoured after sign-in', (
      WidgetTester tester,
    ) async {
      final FakeApi api = FakeApi(
        meOf(<Map<String, Object?>>[
          membershipJson(1, 'Alpha School', <String>['SCHOOL_ADMIN']),
        ]),
      )..school = schoolApi;
      final AppUnderTest app = await pumpApp(tester, api);
      await app.go('/admin/school');
      expect(app.location, '/sign-in');
      await app.signIn();
      expect(app.location, '/admin/school');
    });

    testWidgets('a rename refreshes /me: the app bar shows the new name', (
      WidgetTester tester,
    ) async {
      final FakeApi api = FakeApi(
        meOf(<Map<String, Object?>>[
          membershipJson(1, 'Alpha School', <String>['SCHOOL_ADMIN']),
        ]),
      );
      api.school = (RequestOptions r) {
        if (r.method == 'PATCH' && r.uri.path.endsWith('/school/profile')) {
          api.me = meOf(<Map<String, Object?>>[
            membershipJson(1, 'Beta Renamed', <String>['SCHOOL_ADMIN']),
          ]);
          return CannedResponse(
            200,
            profileJson(version: 4, name: 'Beta Renamed'),
          );
        }
        return schoolApi(r);
      };
      final AppUnderTest app = await pumpApp(
        tester,
        api,
        size: const Size(1200, 1000),
      );
      await app.signIn();
      await app.go('/admin/school');
      final int before = app.meCalls;

      await tester.tap(find.byKey(const Key('school-edit')));
      await app.settleFrames();
      await tester.enterText(
        find.byKey(const Key('profile-field-name')),
        'Beta Renamed',
      );
      await tester.pump();
      await tester.tap(find.byKey(const Key('profile-save')));
      await app.settleFrames();

      expect(app.meCalls, before + 1);
      expect(app.location, '/admin/school');
      expect(
        find.descendant(
          of: find.byType(AppBar),
          matching: find.text('Beta Renamed'),
        ),
        findsOneWidget,
      );
    });
  });

  testWidgets('after sign-out, Back and protected links show no protected '
      'content', (WidgetTester tester) async {
    final AppUnderTest app = await pumpApp(
      tester,
      FakeApi(meOf(<Map<String, Object?>>[alpha])),
    );
    await app.signIn();
    await app.go('/teacher/account');

    await tester.tap(find.byKey(const Key('shell-sign-out')));
    await app.settleFrames();

    expect(app.location, '/sign-in');
    expect(find.text(Strings.signedOutBanner), findsOneWidget);
    expect(app.router.canPop(), isFalse);
    for (final String target in <String>['/teacher', '/teacher/account']) {
      await app.go(target);
      expect(app.location, '/sign-in');
      expect(find.text('Alpha School'), findsNothing);
    }
  });

  group('SCHOOL_ACCESS_DENIED (ADR-022)', () {
    Future<Response<dynamic>> schoolCall(AppUnderTest app, int schoolId) => app
        .container
        .read(schoolApiClientProvider)
        .dio
        .get<dynamic>(
          '/schools/$schoolId/students',
          options: Options(headers: <String, Object>{'X-School-Id': schoolId}),
        );

    testWidgets('one /me refetch, the failed request is not re-run, picker '
        'when more than one school remains', (WidgetTester tester) async {
      final FakeApi api = FakeApi(
        meOf(<Map<String, Object?>>[alpha, beta, membershipJson(3, 'Gamma')]),
      );
      api.school = (_) =>
          CannedResponse(403, problemJson(403, 'SCHOOL_ACCESS_DENIED'));
      final AppUnderTest app = await pumpApp(tester, api);
      await app.signIn();
      await tester.tap(find.text('Alpha School'));
      await app.settleFrames();
      expect(app.location, '/teacher');
      final int before = app.meCalls;

      api.me = meOf(<Map<String, Object?>>[beta, membershipJson(3, 'Gamma')]);
      final Future<void> failed = expectLater(
        schoolCall(app, 1),
        throwsA(isA<DioException>()),
      );
      await app.settleFrames();
      await failed;

      expect(app.harness.adapter.requestsTo('/students'), hasLength(1));
      expect(app.meCalls, before + 1);
      expect(app.location, '/select-school');
      expect(find.text('Alpha School'), findsNothing);
    });

    testWidgets('a denial for a school that is not the selection is '
        'ignored', (WidgetTester tester) async {
      final FakeApi api = FakeApi(meOf(<Map<String, Object?>>[alpha]));
      api.school = (_) =>
          CannedResponse(403, problemJson(403, 'SCHOOL_ACCESS_DENIED'));
      final AppUnderTest app = await pumpApp(tester, api);
      await app.signIn();
      final int before = app.meCalls;

      final Future<void> failed = expectLater(
        schoolCall(app, 99),
        throwsA(isA<DioException>()),
      );
      await app.settleFrames();
      await failed;

      expect(app.meCalls, before);
      expect(app.location, '/teacher');
    });

    testWidgets('loop guard: the server keeps denying -> at most one '
        'refetch, ends on /select-school', (WidgetTester tester) async {
      final FakeApi api = FakeApi(meOf(<Map<String, Object?>>[alpha]));
      api.school = (_) =>
          CannedResponse(403, problemJson(403, 'SCHOOL_ACCESS_DENIED'));
      final AppUnderTest app = await pumpApp(tester, api);
      await app.signIn();
      expect(app.location, '/teacher');
      final int before = app.meCalls;

      final Future<void> failed = expectLater(
        schoolCall(app, 1),
        throwsA(isA<DioException>()),
      );
      await app.settleFrames(60);
      await failed;

      expect(app.meCalls, before + 1);
      expect(app.harness.adapter.requestsTo('/students'), hasLength(1));
      expect(app.location, '/select-school');
      expect(app.container.read(activeSchoolControllerProvider), isNull);
    });
  });

  testWidgets('a link cannot lift a denial; only a tap in the switcher '
      'does (INFO-1)', (WidgetTester tester) async {
    final FakeApi api = FakeApi(meOf(<Map<String, Object?>>[alpha, beta]));
    api.school = (_) =>
        CannedResponse(403, problemJson(403, 'SCHOOL_ACCESS_DENIED'));
    final AppUnderTest app = await pumpApp(tester, api);
    await app.signIn();
    await tester.tap(find.text('Alpha School'));
    await app.settleFrames();
    expect(app.location, '/teacher');

    final Future<void> failed = expectLater(
      app.container
          .read(schoolApiClientProvider)
          .dio
          .get<dynamic>(
            '/schools/1/students',
            options: Options(headers: <String, Object>{'X-School-Id': 1}),
          ),
      throwsA(isA<DioException>()),
    );
    await app.settleFrames();
    await failed;
    expect(app.location, '/select-school');

    await app.go('/select-school?schoolId=1');
    expect(app.container.read(activeSchoolControllerProvider), isNull);
    expect(app.location, '/select-school?schoolId=1');

    await tester.tap(find.text('Alpha School'));
    await app.settleFrames();
    expect(app.container.read(activeSchoolControllerProvider), 1);
    expect(app.location, '/teacher');
  });

  testWidgets('splash: a sign-out action appears when /me takes long '
      '(S6-06)', (WidgetTester tester) async {
    final FakeApi api = FakeApi(meOf(<Map<String, Object?>>[alpha]))
      ..meGate = Completer<void>();
    final AppUnderTest app = await pumpApp(tester, api);
    await app.signIn();
    expect(app.location, '/splash');
    expect(find.byKey(const Key('splash-sign-out')), findsNothing);

    await tester.pump(SplashScreen.signOutDelay);
    await tester.pump();
    expect(find.byKey(const Key('splash-sign-out')), findsOneWidget);

    await tester.tap(find.byKey(const Key('splash-sign-out')));
    await app.settleFrames();
    expect(
      app.container.read(authControllerProvider),
      const SignedOut(SignedOutReason.signedOut),
    );
    expect(app.location, '/sign-in');
    api.meGate!.complete();
    await app.settleFrames();
    expect(app.location, '/sign-in');
  });

  testWidgets('deep link with an unlisted school id is ignored; nothing is '
      'sent with that id', (WidgetTester tester) async {
    final AppUnderTest app = await pumpApp(
      tester,
      FakeApi(meOf(<Map<String, Object?>>[alpha, beta])),
    );
    await app.signIn();

    await app.go('/select-school?schoolId=99');
    expect(app.container.read(activeSchoolControllerProvider), isNull);
    expect(app.location, '/select-school?schoolId=99');
    for (final RequestOptions r in app.harness.adapter.requests) {
      expect(r.uri.toString(), isNot(contains('99')));
      expect(
        r.headers.keys.map((String k) => k.toLowerCase()),
        isNot(contains('x-school-id')),
      );
    }

    await app.go('/select-school?schoolId=2');
    expect(app.container.read(activeSchoolControllerProvider), 2);
    expect(app.location, '/principal');
  });

  testWidgets('sign-in screen shows the expired banner after expiry', (
    WidgetTester tester,
  ) async {
    final AppUnderTest app = await pumpApp(
      tester,
      FakeApi(meOf(<Map<String, Object?>>[alpha])),
    );
    await app.signIn();
    app.container
        .read(authControllerProvider.notifier)
        .markAuthenticatedResponse();
    await app.container.read(authControllerProvider.notifier).expire();
    await app.settleFrames();

    expect(
      app.container.read(authControllerProvider),
      const SignedOut(SignedOutReason.expired),
    );
    expect(app.location, '/sign-in');
    expect(find.text(Strings.expiredBanner), findsOneWidget);
    expect(app.harness.oidc.signInCalls, 1);
  });

  group('Academic structure (M2-02)', () {
    CannedResponse academicApi(RequestOptions r) {
      final String path = r.uri.path;
      if (path.endsWith('/academic-years')) {
        return CannedResponse(
          200,
          yearPageJson(<Map<String, Object?>>[yearJson()]),
        );
      }
      if (path.endsWith('/grade-levels')) {
        return CannedResponse(200, <Object?>[gradeJson()]);
      }
      if (path.endsWith('/sections')) {
        return CannedResponse(200, <Object?>[sectionJson()]);
      }
      if (path.endsWith('/subjects')) {
        return CannedResponse(200, <Object?>[subjectJson()]);
      }
      if (path.endsWith('/campuses')) {
        return CannedResponse(
          200,
          campusPageJson(<Map<String, Object?>>[campusJson()]),
        );
      }
      return const CannedResponse(404, <String, Object?>{});
    }

    for (final (String, String, bool) row in <(String, String, bool)>[
      ('SCHOOL_ADMIN', '/admin', true),
      ('PRINCIPAL', '/principal', false),
      ('TEACHER', '/teacher', false),
    ]) {
      testWidgets('${row.$1}: Academics nav opens the page '
          '${row.$3 ? 'with' : 'without'} write controls; requests carry '
          'X-School-Id', (WidgetTester tester) async {
        final FakeApi api = FakeApi(
          meOf(<Map<String, Object?>>[
            membershipJson(1, 'Alpha School', <String>[row.$1]),
          ]),
        )..school = academicApi;
        final AppUnderTest app = await pumpApp(
          tester,
          api,
          size: const Size(1200, 1000),
        );
        await app.signIn();
        expect(
          find.widgetWithText(NavigationRail, Strings.academics),
          findsOneWidget,
        );

        await tester.tap(find.text(Strings.academics));
        await app.settleFrames();

        expect(app.location, '${row.$2}/academics');
        expect(find.byKey(const Key('year-tile-1')), findsOneWidget);
        expect(
          find.byKey(const Key('add-year')),
          row.$3 ? findsOneWidget : findsNothing,
        );
        expect(
          find.byKey(const Key('year-menu-1')),
          row.$3 ? findsOneWidget : findsNothing,
        );
        await tester.tap(find.byKey(const Key('tab-sections')));
        await app.settleFrames();
        expect(find.text('Class 1 · A'), findsOneWidget);
        await tester.tap(find.byKey(const Key('tab-subjects')));
        await app.settleFrames();
        expect(find.text('English'), findsOneWidget);
        for (final String path in <String>[
          '/academic-years',
          '/grade-levels',
          '/sections',
          '/subjects',
        ]) {
          final RequestOptions r = app.harness.adapter.requestsTo(path).last;
          expect(r.headers['X-School-Id'], 1, reason: path);
        }
        final RequestOptions sections = app.harness.adapter
            .requestsTo('/sections')
            .last;
        expect(sections.uri.queryParameters['academicYearId'], '1');
      });
    }

    testWidgets('SCHOOL_ADMIN adds a subject: POST with X-School-Id, then it '
        'is listed', (WidgetTester tester) async {
      final List<Map<String, Object?>> subjects = <Map<String, Object?>>[
        subjectJson(),
      ];
      final FakeApi api = FakeApi(
        meOf(<Map<String, Object?>>[
          membershipJson(1, 'Alpha School', <String>['SCHOOL_ADMIN']),
        ]),
      );
      api.school = (RequestOptions r) {
        if (r.method == 'POST' && r.uri.path.endsWith('/subjects')) {
          subjects.add(subjectJson(id: 43, code: 'ART', name: 'Art'));
          return CannedResponse(201, subjects.last);
        }
        if (r.uri.path.endsWith('/subjects')) {
          return CannedResponse(200, subjects);
        }
        return academicApi(r);
      };
      final AppUnderTest app = await pumpApp(
        tester,
        api,
        size: const Size(1200, 1000),
      );
      await app.signIn();
      await app.go('/admin/academics');
      await tester.tap(find.byKey(const Key('tab-subjects')));
      await app.settleFrames();

      await tester.tap(find.byKey(const Key('add-subject')));
      await app.settleFrames();
      await tester.enterText(
        find.byKey(const Key('subject-field-code')),
        'art',
      );
      await tester.enterText(
        find.byKey(const Key('subject-field-name')),
        'Art',
      );
      await tester.pump();
      await tester.tap(find.byKey(const Key('subject-save')));
      await app.settleFrames();

      final RequestOptions post = app.harness.adapter
          .requestsTo('/subjects')
          .firstWhere((RequestOptions r) => r.method == 'POST');
      expect(post.headers['X-School-Id'], 1);
      expect(find.text('Art'), findsOneWidget);
    });

    for (final String role in <String>[
      'NON_TEACHING_STAFF',
      'STUDENT',
      'PARENT',
    ]) {
      testWidgets('$role: no Academics item; the links go home', (
        WidgetTester tester,
      ) async {
        final FakeApi api = FakeApi(
          meOf(<Map<String, Object?>>[
            membershipJson(1, 'Alpha School', <String>[role]),
          ]),
        )..school = academicApi;
        final AppUnderTest app = await pumpApp(tester, api);
        await app.signIn();
        final String home = app.location;
        expect(find.text(Strings.academics), findsNothing);
        for (final String target in <String>[
          '/admin/academics',
          '/principal/academics',
          '/teacher/academics',
          '$home/academics',
        ]) {
          await app.go(target);
          expect(app.location, home, reason: target);
        }
        expect(app.harness.adapter.requestsTo('/academic-years'), isEmpty);
      });
    }
  });
}
