import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oidc_core/oidc_core.dart';
import 'package:school_api_client/school_api_client.dart';
import 'package:school_platform/core/auth/auth_controller.dart';
import 'package:school_platform/core/auth/auth_state.dart';
import 'package:school_platform/core/auth/oidc_client.dart';
import 'package:school_platform/core/auth/web_callback.dart';
import 'package:school_platform/core/network/api_client_provider.dart';
import 'package:school_platform/core/tenancy/active_role_controller.dart';
import 'package:school_platform/core/tenancy/active_school_controller.dart';
import 'package:school_platform/core/tenancy/current_user_repository.dart';
import 'package:school_platform/core/tenancy/school_preference_store.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_oidc_client.dart';
import '../../support/library_like_oidc_client.dart';
import '../../support/test_container.dart';

/// Answers `/me` per signed-in subject (by the fake's token), optionally
/// holding responses until released.
class MeServer {
  final Map<String, Map<String, Object?>> users =
      <String, Map<String, Object?>>{};
  late FakeOidcClient oidc;
  Completer<void>? hold;
  int meCalls = 0;

  Future<CannedResponse> handle(RequestOptions r) async {
    if (r.uri.path.endsWith('/me')) {
      meCalls++;
      final String subject = oidc.subject;
      final Completer<void>? gate = hold;
      if (gate != null) {
        await gate.future;
      }
      return CannedResponse(200, users[subject]!);
    }
    return const CannedResponse(200, <String, Object?>{});
  }
}

void main() {
  final Map<String, Object?> schoolX = membershipJson(1, 'Xavier School');
  final Map<String, Object?> schoolY = membershipJson(2, 'Yellow School');
  final Map<String, Object?> schoolZ = membershipJson(3, 'Zenith School');

  late MeServer server;
  late TestHarness harness;
  late ProviderContainer c;

  void setUpHarness({bool isWeb = false, Uri? webCallback}) {
    server = MeServer();
    harness = TestHarness(
      adapter: FakeHttpAdapter(<CannedResponse>[], handler: server.handle),
      isWeb: isWeb,
      webCallback: webCallback,
    );
    server.oidc = harness.oidc;
    c = harness.container();
    c.listen<int?>(activeSchoolControllerProvider, (_, _) {});
    c.listen<String?>(activeRoleProvider, (_, _) {});
  }

  Future<CurrentUser> loadMe() =>
      c.read(currentUserProvider(c.read(sessionKeyProvider)!).future);

  group('sign-out', () {
    setUp(() {
      setUpHarness();
      server.users['subject-a'] = currentUserJson(
        userId: 1,
        memberships: <Map<String, Object?>>[
          schoolX,
          membershipJson(2, 'Yellow School', <String>['TEACHER', 'PARENT']),
        ],
      );
    });

    test('clears tokens, /me, selection, role and preference locally, and '
        'completes offline when revoke and end-session fail', () async {
      await signInNow(c);
      await loadMe();
      c.read(activeSchoolControllerProvider.notifier).select(2);
      c.read(activeRoleProvider.notifier).select('PARENT');
      await Future<void>.delayed(Duration.zero);
      expect(await harness.secureStore.read(SchoolPreferenceStore.key), '2');
      await harness.tokenStore.set(
        OidcStoreNamespace.secureTokens,
        key: 'current_token',
        value: 'stored-token',
      );
      harness.oidc.revokeError = const OidcNetworkFailure();
      harness.oidc.endSessionError = const OidcNetworkFailure();

      await auth(c).signOut();

      expect(
        c.read(authControllerProvider),
        const SignedOut(SignedOutReason.signedOut),
      );
      expect(c.read(sessionKeyProvider), isNull);
      expect(c.read(currentUserStateProvider), isNull);
      expect(c.read(activeSchoolControllerProvider), isNull);
      expect(c.read(activeRoleProvider), isNull);
      expect(harness.oidc.accessToken, isNull);
      expect(
        harness.secureStore.values.keys.where(
          (String k) => k.startsWith('oidc.') || k.startsWith('user.'),
        ),
        isEmpty,
      );
      expect(harness.imageCacheClears, 1);
      expect(harness.oidc.revokeCalls, 1);
      expect(harness.oidc.endSessionCalls, 1);
      expect(await harness.secureStore.read(AuthStorageKeys.forceLogin), '1');
      // No /me call after sign-out.
      expect(server.meCalls, 1);
    });

    test('late responses do not repopulate state', () async {
      await signInNow(c);
      server.hold = Completer<void>();
      final Future<CurrentUser> pendingMe = loadMe();
      final Future<Response<dynamic>> pendingCall = c
          .read(schoolApiClientProvider)
          .dio
          .get<dynamic>('/me');
      await Future<void>.delayed(Duration.zero);

      await auth(c).signOut();
      server.hold!.complete();

      await expectLater(pendingCall, throwsA(isA<DioException>()));
      await expectLater(pendingMe, throwsA(anything));
      await Future<void>.delayed(Duration.zero);
      expect(c.read(currentUserStateProvider), isNull);
      expect(c.read(activeSchoolControllerProvider), isNull);
      expect(c.read(authControllerProvider), isA<SignedOut>());
    });

    test('next sign-in after sign-out sends prompt=login (no login_hint); '
        'end-session gets the id_token_hint', () async {
      await signInNow(c);
      final String idToken = harness.oidc.issuedSecrets.firstWhere(
        (String s) => s.contains('-id-'),
      );
      final String refreshToken = harness.oidc.issuedSecrets.firstWhere(
        (String s) => s.contains('-refresh-'),
      );
      await auth(c).signOut();
      await auth(c).signIn();

      expect(harness.oidc.forceLoginRequests, <bool>[false, true]);
      expect(harness.oidc.endSessionHints.single.idToken, idToken);
      // ADR-023: the refresh (offline) token is revoked at the server.
      expect(harness.oidc.revokedTokens, <String>[refreshToken]);
      expect(c.read(authControllerProvider), isA<SignedIn>());
      // A later sign-in (no new sign-out) is no longer forced.
      expect(
        await harness.secureStore.read(AuthStorageKeys.forceLogin),
        isNull,
      );
    });
  });

  group('revocation queue (ADR-023)', () {
    test('queued before the revocation call: the app is killed while '
        'revoking -> the token is still queued and revoked on the next '
        'start (S6-04)', () async {
      setUpHarness();
      await signInNow(c);
      final String refreshToken = harness.oidc.issuedSecrets.firstWhere(
        (String s) => s.contains('-refresh-'),
      );
      harness.oidc.revokeGate = Completer<void>(); // never completes: killed

      unawaited(auth(c).signOut());
      await pumpEventQueue();

      expect(harness.oidc.revokeCalls, 1);
      expect(
        await harness.secureStore.read(AuthStorageKeys.pendingRevoke),
        contains(refreshToken),
      );

      harness.oidc.revokeGate = null;
      await settle(harness.container());
      await pumpEventQueue();

      expect(harness.oidc.revokedTokens, <String>[refreshToken]);
      expect(
        await harness.secureStore.read(AuthStorageKeys.pendingRevoke),
        isNull,
      );
    });

    test('start-up retry and a sign-out at the same time lose no update '
        '(S6-04)', () async {
      setUpHarness();
      await harness.secureStore.write(
        AuthStorageKeys.pendingRevoke,
        '["queued-a"]',
      );
      final Completer<void> gate = Completer<void>();
      harness.oidc.revokeGate = gate;
      await signInNow(c); // start-up retry of "queued-a" is now blocked
      final String refreshB = harness.oidc.issuedSecrets.firstWhere(
        (String s) => s.contains('-refresh-'),
      );
      // "queued-a" succeeds, the new token fails (offline).
      harness.oidc.revokeFailsFor = (String t) => t == refreshB;

      final Future<void> signingOut = auth(c).signOut();
      await pumpEventQueue();
      gate.complete();
      await signingOut;
      await pumpEventQueue();

      expect(harness.oidc.revokedTokens, <String>['queued-a']);
      expect(
        await harness.secureStore.read(AuthStorageKeys.pendingRevoke),
        '["$refreshB"]',
      );
    });

    test('slow storage: concurrent retry, sign-out and a second retry keep '
        'exactly the failed token (S6-04)', () async {
      harness = TestHarness(storageDelay: const Duration(milliseconds: 2));
      c = harness.container();
      await signInNow(c);
      await harness.secureStore.write(
        AuthStorageKeys.pendingRevoke,
        '["queued-a","queued-b","queued-c","queued-d"]',
      );
      final String refreshB = harness.oidc.issuedSecrets.firstWhere(
        (String s) => s.contains('-refresh-'),
      );
      harness.oidc.revokeFailsFor = (String t) => t == refreshB;

      await Future.wait(<Future<void>>[
        auth(c).retryPendingRevocations(),
        auth(c).signOut(),
        auth(c).retryPendingRevocations(),
      ]);

      expect(harness.oidc.revokedTokens.toSet(), <String>{
        'queued-a',
        'queued-b',
        'queued-c',
        'queued-d',
      });
      expect(
        await harness.secureStore.read(AuthStorageKeys.pendingRevoke),
        '["$refreshB"]',
      );
    });

    test('a refresh completing after sign-out (library saves it anyway) is '
        'removed and revoked; the next launch stays signed out with '
        'prompt=login (S6-01)', () async {
      server = MeServer();
      harness = TestHarness(
        adapter: FakeHttpAdapter(<CannedResponse>[], handler: server.handle),
        oidcFor: LibraryLikeOidcClient.new,
      );
      server.oidc = harness.oidc;
      server.users['subject-a'] = currentUserJson();
      c = harness.container();
      final LibraryLikeOidcClient lib = harness.oidc as LibraryLikeOidcClient;
      await signInNow(c);

      lib.refreshGate = Completer<void>();
      harness.clock.advance(const Duration(hours: 1));
      final Future<String?> pending = auth(c).validAccessToken();
      await pumpEventQueue();
      await auth(c).signOut();
      lib.refreshGate!.complete();
      expect(await pending, isNull);
      await pumpEventQueue();

      expect(
        harness.secureStore.values.keys.where(
          (String k) => k.startsWith('oidc.'),
        ),
        isEmpty,
      );
      expect(lib.accessToken, isNull);
      // Both the signed-out token and the late one were revoked.
      expect(lib.revokedTokens, lib.issuedRefreshTokens);
      expect(
        await harness.secureStore.read(AuthStorageKeys.pendingRevoke),
        isNull,
      );

      final ProviderContainer next = harness.container();
      expect(await settle(next), const SignedOut(SignedOutReason.none));
      expect(await harness.secureStore.read(AuthStorageKeys.forceLogin), '1');
    });

    test('a refresh the controller gave up on (timeout) that the library '
        'saves after sign-out is removed and revoked; next launch stays '
        'signed out (V6-04)', () async {
      harness = TestHarness(oidcFor: LibraryLikeOidcClient.new);
      c = harness.container();
      final LibraryLikeOidcClient lib = harness.oidc as LibraryLikeOidcClient;
      await signInNow(c);

      lib.refreshGate = Completer<void>();
      lib.timeoutFires = Completer<void>();
      harness.clock.advance(const Duration(hours: 1));
      final Future<String?> pending = auth(c).validAccessToken();
      await pumpEventQueue();
      lib.timeoutFires!.complete(); // 20 s limit: "network failure"
      await pending;
      expect(c.read(authControllerProvider), isA<SignedIn>());

      await auth(c).signOut();
      lib.refreshGate!.complete(); // the abandoned library call saves now
      await lib.libraryRefreshDone;
      await pumpEventQueue();

      expect(
        harness.secureStore.values.keys.where(
          (String k) => k.startsWith('oidc.'),
        ),
        isEmpty,
      );
      expect(lib.accessToken, isNull);
      expect(lib.revokedTokens.toSet(), lib.issuedRefreshTokens.toSet());
      expect(lib.issuedRefreshTokens, hasLength(2));
      expect(
        await harness.secureStore.read(AuthStorageKeys.pendingRevoke),
        isNull,
      );
      expect(await harness.secureStore.read(AuthStorageKeys.forceLogin), '1');
      expect(
        await settle(harness.container()),
        const SignedOut(SignedOutReason.none),
      );
    });

    test('sign-in waits until a late session is fully discarded before the '
        'new interactive sign-in starts (V6-07)', () async {
      harness = TestHarness(oidcFor: LibraryLikeOidcClient.new);
      c = harness.container();
      final LibraryLikeOidcClient lib = harness.oidc as LibraryLikeOidcClient;
      await signInNow(c);

      lib.refreshGate = Completer<void>();
      lib.timeoutFires = Completer<void>();
      harness.clock.advance(const Duration(hours: 1));
      final Future<String?> pending = auth(c).validAccessToken();
      await pumpEventQueue();
      lib.timeoutFires!.complete();
      await pending;
      await auth(c).signOut();
      lib.timeoutFires = null;

      // The late result lands; its discard is held at the revocation call.
      lib.revokeGate = Completer<void>();
      lib.refreshGate!.complete();
      await lib.libraryRefreshDone;
      await pumpEventQueue();
      final String lateToken = lib.issuedRefreshTokens.last;
      final int signInsBefore = lib.signInCalls;

      final Future<void> signIn = auth(c).signIn();
      await pumpEventQueue();
      expect(
        lib.signInCalls,
        signInsBefore,
        reason: 'no interactive sign-in while the discard is still running',
      );
      expect(c.read(authControllerProvider), isA<SignedOut>());

      lib.revokeGate!.complete();
      await signIn;
      await pumpEventQueue();
      expect(lib.signInCalls, signInsBefore + 1);
      expect(c.read(authControllerProvider), isA<SignedIn>());
      expect(lib.revokedTokens, contains(lateToken));
      expect(lib.accessToken, isNotNull, reason: 'the new session survives');
    });

    test(
      'same, provider unreachable: the late token is queued (V6-04)',
      () async {
        harness = TestHarness(oidcFor: LibraryLikeOidcClient.new);
        c = harness.container();
        final LibraryLikeOidcClient lib = harness.oidc as LibraryLikeOidcClient;
        await signInNow(c);
        lib.refreshGate = Completer<void>();
        lib.timeoutFires = Completer<void>();
        harness.clock.advance(const Duration(hours: 1));
        final Future<String?> pending = auth(c).validAccessToken();
        await pumpEventQueue();
        lib.timeoutFires!.complete();
        await pending;
        lib.revokeError = const OidcNetworkFailure();
        await auth(c).signOut();
        lib.refreshGate!.complete();
        await lib.libraryRefreshDone;
        await pumpEventQueue();

        final String? queued = await harness.secureStore.read(
          AuthStorageKeys.pendingRevoke,
        );
        for (final String token in lib.issuedRefreshTokens) {
          expect(queued, contains(token));
        }
        expect(
          harness.secureStore.values.keys.where(
            (String k) => k.startsWith('oidc.'),
          ),
          isEmpty,
        );
      },
    );

    test('signing in again while the abandoned refresh is still running: '
        'it lands (and is revoked) before the new sign-in, which is kept '
        '(V6-04)', () async {
      harness = TestHarness(oidcFor: LibraryLikeOidcClient.new);
      c = harness.container();
      final LibraryLikeOidcClient lib = harness.oidc as LibraryLikeOidcClient;
      await signInNow(c);
      lib.refreshGate = Completer<void>();
      lib.timeoutFires = Completer<void>();
      harness.clock.advance(const Duration(hours: 1));
      final Future<String?> pending = auth(c).validAccessToken();
      await pumpEventQueue();
      lib.timeoutFires!.complete();
      await pending;
      await auth(c).signOut();
      lib.timeoutFires = null;

      final Future<void> signingIn = auth(c).signIn();
      await pumpEventQueue();
      expect(lib.signInCalls, 1, reason: 'waits for the abandoned refresh');
      lib.refreshGate!.complete();
      await signingIn;
      await pumpEventQueue();

      expect(lib.signInCalls, 2);
      expect(c.read(authControllerProvider), isA<SignedIn>());
      final String current = lib.issuedRefreshTokens.last;
      expect(lib.revokedTokens, isNot(contains(current)));
      expect(lib.revokedTokens.toSet(), <String>{
        ...lib.issuedRefreshTokens.take(2),
      });
      expect(
        harness.secureStore.values.keys.where(
          (String k) => k.startsWith('oidc.'),
        ),
        isNotEmpty,
      );
      expect(lib.accessToken, isNotNull);
    });

    test('abandoned refresh still running after the wait limit: sign-in is '
        'refused with the failure banner; once it lands it is revoked and '
        'the next sign-in is kept (V6-06)', () async {
      harness = TestHarness(oidcFor: LibraryLikeOidcClient.new);
      c = harness.container();
      final LibraryLikeOidcClient lib = harness.oidc as LibraryLikeOidcClient;
      await signInNow(c);
      lib.refreshGate = Completer<void>();
      lib.timeoutFires = Completer<void>();
      harness.clock.advance(const Duration(hours: 1));
      final Future<String?> pending = auth(c).validAccessToken();
      await pumpEventQueue();
      lib.timeoutFires!.complete();
      await pending;
      await auth(c).signOut();
      lib.timeoutFires = null;

      lib.waitLimitFires = Completer<void>()..complete();
      await auth(c).signIn();
      await pumpEventQueue();
      expect(lib.signInCalls, 1, reason: 'no sign-in while it still runs');
      expect(
        c.read(authControllerProvider),
        const SignedOut(SignedOutReason.failed),
      );

      lib.refreshGate!.complete();
      await lib.libraryRefreshDone;
      await pumpEventQueue();
      expect(lib.accessToken, isNull, reason: 'late session discarded');
      final String late = lib.issuedRefreshTokens.last;
      expect(lib.revokedTokens, contains(late));

      lib.waitLimitFires = null;
      await auth(c).signIn();
      await pumpEventQueue();
      expect(lib.signInCalls, 2);
      expect(c.read(authControllerProvider), isA<SignedIn>());
      expect(lib.revokedTokens, isNot(contains(lib.issuedRefreshTokens.last)));
      expect(lib.accessToken, isNotNull);
    });

    test(
      'defence: a stale refresh result stored while a newer session is '
      'signed in ends that session and revokes what was stored (V6-06)',
      () async {
        harness = TestHarness(oidcFor: LibraryLikeOidcClient.new);
        c = harness.container();
        final LibraryLikeOidcClient lib = harness.oidc as LibraryLikeOidcClient;
        await signInNow(c);
        lib.refreshGate = Completer<void>();
        lib.timeoutFires = Completer<void>();
        harness.clock.advance(const Duration(hours: 1));
        final Future<String?> pending = auth(c).validAccessToken();
        await pumpEventQueue();
        lib.timeoutFires!.complete();
        await pending;
        await auth(c).signOut();
        lib.timeoutFires = null;

        // Pretend the sign-in check let the new sign-in through.
        lib.reportIdle = true;
        lib.waitLimitFires = Completer<void>()..complete();
        await auth(c).signIn();
        await pumpEventQueue();
        expect(c.read(authControllerProvider), isA<SignedIn>());

        lib.refreshGate!.complete();
        await lib.libraryRefreshDone;
        await pumpEventQueue();

        expect(
          c.read(authControllerProvider),
          const SignedOut(SignedOutReason.failed),
        );
        expect(lib.accessToken, isNull);
        expect(lib.revokedTokens, contains(lib.issuedRefreshTokens.last));
        expect(
          harness.secureStore.values.keys.where(
            (String k) => k.startsWith('oidc.'),
          ),
          isEmpty,
        );
      },
    );

    test('same race, provider unreachable: the late token stays queued '
        '(S6-01)', () async {
      harness = TestHarness(oidcFor: LibraryLikeOidcClient.new);
      c = harness.container();
      final LibraryLikeOidcClient lib = harness.oidc as LibraryLikeOidcClient;
      await signInNow(c);
      lib.refreshGate = Completer<void>();
      lib.revokeError = const OidcNetworkFailure();
      harness.clock.advance(const Duration(hours: 1));
      final Future<String?> pending = auth(c).validAccessToken();
      await pumpEventQueue();
      await auth(c).signOut();
      lib.refreshGate!.complete();
      await pending;
      await pumpEventQueue();

      final String? queued = await harness.secureStore.read(
        AuthStorageKeys.pendingRevoke,
      );
      for (final String token in lib.issuedRefreshTokens) {
        expect(queued, contains(token));
      }
      expect(await settle(harness.container()), isA<SignedOut>());
    });

    test('offline sign-out queues the revocation in secure storage; the next '
        'start retries it and deletes the record', () async {
      setUpHarness();
      server.users['subject-a'] = currentUserJson();
      await signInNow(c);
      final String refreshToken = harness.oidc.issuedSecrets.firstWhere(
        (String s) => s.contains('-refresh-'),
      );
      harness.oidc.revokeError = const OidcNetworkFailure();
      harness.oidc.endSessionError = const OidcNetworkFailure();

      await auth(c).signOut();

      expect(c.read(authControllerProvider), isA<SignedOut>());
      final String? queued = await harness.secureStore.read(
        AuthStorageKeys.pendingRevoke,
      );
      expect(queued, contains(refreshToken));
      // Only the refresh token is kept: no access or ID token.
      expect(queued, isNot(contains('-access-')));
      expect(queued, isNot(contains('-id-')));

      // Next launch, provider reachable again.
      harness.oidc.revokeError = null;
      final ProviderContainer next = harness.container();
      await settle(next);

      expect(harness.oidc.revokedTokens, <String>[refreshToken]);
      expect(
        await harness.secureStore.read(AuthStorageKeys.pendingRevoke),
        isNull,
      );
    });

    test('still failing at the next start: the record stays', () async {
      setUpHarness();
      await harness.secureStore.write(
        AuthStorageKeys.pendingRevoke,
        '["queued-refresh"]',
      );
      harness.oidc.revokeError = const OidcNetworkFailure();

      await settle(c);

      expect(
        await harness.secureStore.read(AuthStorageKeys.pendingRevoke),
        '["queued-refresh"]',
      );
    });

    test('web never queues a token (sessionStorage holds no tokens)', () async {
      setUpHarness(isWeb: true);
      harness.oidc.pendingRequests['s1'] = true;
      await auth(c).handleWebRedirect(
        Uri.parse('http://localhost:3000/auth/callback?code=c&state=s1'),
      );
      harness.oidc.revokeError = const OidcNetworkFailure();

      await auth(c).signOut();

      expect(
        await harness.sessionStore.read(AuthStorageKeys.pendingRevoke),
        isNull,
      );
    });

    test('30-day limit: the refresh returns invalid_grant -> normal expired '
        'state (the app does not track the month)', () async {
      setUpHarness();
      server.users['subject-a'] = currentUserJson();
      harness.oidc.storedSession = true;
      harness.oidc.refreshError = const OidcRefreshRejected();

      // Restored, then the first API call refreshes and is refused.
      await settle(c);
      await Future<void>.delayed(const Duration(milliseconds: 10));

      expect(harness.oidc.refreshCalls, 1);
      expect(
        c.read(authControllerProvider),
        const SignedOut(SignedOutReason.expired),
      );
      expect(harness.oidc.signInCalls, 0);
    });
  });

  group('subject change (S-03)', () {
    setUp(setUpHarness);

    test('A selects X, signs out; B (also lists X) never sees A selection '
        'or name, and gets no auto-select with two schools', () async {
      server.users['subject-a'] = currentUserJson(
        userId: 1,
        fullName: 'User A',
        memberships: <Map<String, Object?>>[schoolX, schoolY],
      );
      server.users['subject-b'] = currentUserJson(
        userId: 2,
        fullName: 'User B',
        memberships: <Map<String, Object?>>[schoolX, schoolZ],
      );
      await signInNow(c);
      await loadMe();
      c.read(activeSchoolControllerProvider.notifier).select(1);
      expect(c.read(activeMembershipProvider)?.schoolName, 'Xavier School');

      await auth(c).signOut();
      harness.oidc.subject = 'subject-b';
      server.hold = Completer<void>();
      await auth(c).signIn();

      // While B's /me loads, nothing of A is visible.
      final AsyncValue<CurrentUser>? loading = c.read(currentUserStateProvider);
      expect(loading?.hasValue, isFalse);
      expect(c.read(activeSchoolControllerProvider), isNull);
      expect(c.read(activeMembershipProvider), isNull);

      server.hold!.complete();
      final CurrentUser b = await loadMe();
      expect(b.fullName, 'User B');
      expect(c.read(activeSchoolControllerProvider), isNull);
      expect(c.read(activeRoleProvider), isNull);
    });

    test('B with exactly one membership is auto-selected', () async {
      server.users['subject-a'] = currentUserJson(
        userId: 1,
        memberships: <Map<String, Object?>>[schoolX, schoolY],
      );
      server.users['subject-b'] = currentUserJson(
        userId: 2,
        memberships: <Map<String, Object?>>[schoolX],
      );
      await signInNow(c);
      await loadMe();
      c.read(activeSchoolControllerProvider.notifier).select(2);
      await auth(c).signOut();
      harness.oidc.subject = 'subject-b';
      await auth(c).signIn();
      await loadMe();

      expect(c.read(activeSchoolControllerProvider), 1);
    });
  });

  group('restore and expiry', () {
    test('mobile restore refreshes on first use (no wall clock)', () async {
      setUpHarness();
      server.users['subject-a'] = currentUserJson();
      harness.oidc.storedSession = true;

      expect(await settle(c), isA<SignedIn>());
      await loadMe();
      expect(harness.oidc.refreshCalls, 1);
      expect(harness.oidc.signInCalls, 0);
    });

    test('provider unreachable at start-up: failed banner, no sign-in '
        'started', () async {
      setUpHarness();
      harness.oidc.restoreError = const OidcNetworkFailure();

      expect(await settle(c), const SignedOut(SignedOutReason.failed));
      expect(harness.oidc.signInCalls, 0);
    });

    test('a 401 straight after a fresh sign-in shows the failed state and '
        'never signs in again by itself', () async {
      setUpHarness();
      harness.adapter.handler = (_) async =>
          CannedResponse(401, problemJson(401, 'UNAUTHENTICATED'));
      await signInNow(c);
      await expectLater(loadMe(), throwsA(anything));

      expect(
        c.read(authControllerProvider),
        const SignedOut(SignedOutReason.failed),
      );
      await Future<void>.delayed(const Duration(milliseconds: 10));
      expect(harness.oidc.signInCalls, 1);
    });

    test('expired: no automatic sign-in', () async {
      setUpHarness();
      server.users['subject-a'] = currentUserJson();
      await signInNow(c);
      await loadMe();
      harness.oidc.refreshError = const OidcRefreshRejected();
      harness.clock.advance(const Duration(hours: 1));
      await expectLater(
        c.read(schoolApiClientProvider).dio.get<dynamic>('/me'),
        throwsA(isA<DioException>()),
      );

      expect(
        c.read(authControllerProvider),
        const SignedOut(SignedOutReason.expired),
      );
      await Future<void>.delayed(const Duration(milliseconds: 10));
      expect(harness.oidc.signInCalls, 1);
    });
  });

  group('web', () {
    test('one-shot reload restore: a single top-level redirect, never '
        'twice', () async {
      setUpHarness(isWeb: true);
      await harness.sessionStore.write(AuthStorageKeys.webActive, '1');

      expect(await settle(c), isA<Authenticating>());
      expect(harness.oidc.signInCalls, 1);
      expect(harness.oidc.forceLoginRequests.single, isFalse);

      // The user came back without completing: no second redirect.
      final ProviderContainer again = harness.container();
      expect(await settle(again), const SignedOut(SignedOutReason.none));
      expect(harness.oidc.signInCalls, 1);
    });

    test('no reload restore after an expiry or sign-out', () async {
      setUpHarness(isWeb: true);
      expect(await settle(c), const SignedOut(SignedOutReason.none));
      expect(harness.oidc.signInCalls, 0);
    });

    test('callback for the pending request signs in; replaying it is '
        'ignored (state and verifier deleted)', () async {
      final Uri callback = Uri.parse(
        'http://localhost:3000/auth/callback?code=c1&state=s1',
      );
      setUpHarness(isWeb: true, webCallback: callback);
      harness.oidc.pendingRequests['s1'] = true;

      expect(await settle(c), isA<SignedIn>());
      expect(harness.oidc.pendingRequests, isEmpty);
      expect(await harness.sessionStore.read(AuthStorageKeys.webActive), '1');

      final ProviderContainer replay = harness.container();
      expect(await settle(replay), const SignedOut(SignedOutReason.none));
    });

    test('mismatched state is rejected', () async {
      setUpHarness(
        isWeb: true,
        webCallback: Uri.parse(
          'http://localhost:3000/auth/callback?code=c1&state=evil',
        ),
      );
      harness.oidc.pendingRequests['s1'] = true;

      expect(await settle(c), const SignedOut(SignedOutReason.failed));
      expect(c.read(sessionKeyProvider), isNull);
      expect(harness.oidc.pendingRequests, isEmpty);
    });

    test('response without a pending request is ignored', () async {
      setUpHarness(
        isWeb: true,
        webCallback: Uri.parse(
          'http://localhost:3000/auth/callback?code=c1&state=s1',
        ),
      );

      expect(await settle(c), const SignedOut(SignedOutReason.none));
      expect(harness.oidc.signInCalls, 0);
    });

    test('bad nonce / iss / aud (validation failure) is rejected and the '
        'request is consumed', () async {
      setUpHarness(
        isWeb: true,
        webCallback: Uri.parse(
          'http://localhost:3000/auth/callback?code=c1&state=s1',
        ),
      );
      harness.oidc.pendingRequests['s1'] = false;

      expect(await settle(c), const SignedOut(SignedOutReason.failed));
      expect(harness.oidc.pendingRequests, isEmpty);
    });

    test('the callback URL is removed from the address bar', () {
      final List<String> replaced = <String>[];
      final Uri redirect = Uri.parse('http://localhost:3000/auth/callback');

      final Uri? captured = captureWebCallback(
        Uri.parse('http://localhost:3000/auth/callback?code=c&state=s'),
        redirect,
        replaced.add,
      );
      expect(captured?.queryParameters['code'], 'c');
      expect(replaced, <String>['/']);

      replaced.clear();
      expect(
        captureWebCallback(
          Uri.parse('http://localhost:3000/teacher'),
          redirect,
          replaced.add,
        ),
        isNull,
      );
      expect(
        captureWebCallback(
          Uri.parse('http://evil.test:3000/auth/callback?code=c&state=s'),
          redirect,
          replaced.add,
        ),
        isNull,
      );
      expect(replaced, isEmpty);
    });
  });
}
