import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:school_platform/core/auth/auth_controller.dart';
import 'package:school_platform/core/auth/auth_state.dart';
import 'package:school_platform/core/auth/oidc_client.dart';
import 'package:school_platform/core/network/api_client_provider.dart';
import 'package:school_platform/core/network/auth_interceptor.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_oidc_client.dart';
import '../../support/test_container.dart';

void main() {
  group(
    'isApiRequest (bearer only for the exact API origin and base path)',
    () {
      final Uri base = Uri.parse(testApiBase);
      final Map<String, bool> cases = <String, bool>{
        'https://api.example.invalid/api/v1': true,
        'https://api.example.invalid/api/v1/me': true,
        'https://API.example.invalid/api/v1/me': true,
        'https://api.example.invalid:443/api/v1/me': true,
        'https://api.example.invalid/api/v10/me': false,
        'https://api.example.invalid/api/me': false,
        'https://api.example.invalid/other': false,
        'http://api.example.invalid/api/v1/me': false,
        'https://api.example.invalid:8443/api/v1/me': false,
        'https://evil.example.invalid/api/v1/me': false,
        'https://api.example.invalid.evil.test/api/v1/me': false,
        'https://user@api.example.invalid/api/v1/me': false,
        '$fakeIssuer/protocol/openid-connect/token': false,
      };
      cases.forEach((String url, bool expected) {
        test('$url -> $expected', () {
          expect(isApiRequest(Uri.parse(url), base), expected);
        });
      });
    },
  );

  late TestHarness harness;
  late ProviderContainer container;
  late Dio dio;

  Future<void> setUpSignedIn({
    Future<CannedResponse> Function(RequestOptions options)? handler,
  }) async {
    harness = TestHarness(
      adapter: FakeHttpAdapter(<CannedResponse>[], handler: handler),
    );
    container = harness.container();
    await signInNow(container);
    dio = container.read(schoolApiClientProvider).dio;
  }

  String? bearer(RequestOptions r) => r.headers['Authorization'] as String?;

  test('attaches the bearer to API requests only (not other hosts, ports, '
      'schemes or the issuer)', () async {
    await setUpSignedIn(
      handler: (_) async => const CannedResponse(200, <String, Object?>{}),
    );
    await dio.get<dynamic>('/me');
    for (final String url in <String>[
      'https://evil.example.invalid/api/v1/me',
      'https://api.example.invalid:8443/api/v1/me',
      'http://api.example.invalid/api/v1/me',
      '$fakeIssuer/protocol/openid-connect/userinfo',
    ]) {
      await dio.getUri<dynamic>(
        Uri.parse(url),
        options: Options(headers: <String, Object>{'Authorization': 'x'}),
      );
    }

    final List<RequestOptions> sent = harness.adapter.requests;
    expect(bearer(sent.first), startsWith('Bearer fake-access-'));
    for (final RequestOptions other in sent.skip(1)) {
      expect(bearer(other), isNull, reason: '${other.uri}');
    }
  });

  test('401 -> exactly one refresh and one retry with the same '
      'Idempotency-Key', () async {
    int calls = 0;
    await setUpSignedIn(
      handler: (_) async => ++calls == 1
          ? CannedResponse(401, problemJson(401, 'UNAUTHENTICATED'))
          : const CannedResponse(200, <String, Object?>{'ok': true}),
    );
    final Response<dynamic> response = await dio.post<dynamic>(
      '/schools/1/attendance',
      data: <String, Object?>{'x': 1},
      options: Options(headers: <String, Object>{'Idempotency-Key': 'idem-1'}),
    );

    expect(response.statusCode, 200);
    expect(harness.oidc.refreshCalls, 1);
    final List<RequestOptions> sent = harness.adapter.requests;
    expect(sent, hasLength(2));
    expect(sent[0].headers['Idempotency-Key'], 'idem-1');
    expect(sent[1].headers['Idempotency-Key'], 'idem-1');
    expect(bearer(sent[1]), isNot(bearer(sent[0])));
    expect(sent[1].extra[authRetriedKey], isTrue);
    expect(container.read(authControllerProvider), isA<SignedIn>());
  });

  test('401 without a problem body is handled the same way', () async {
    int calls = 0;
    await setUpSignedIn(
      handler: (_) async => ++calls == 1
          ? const CannedResponse(401, '')
          : const CannedResponse(200, <String, Object?>{}),
    );
    await dio.get<dynamic>('/me');
    expect(harness.oidc.refreshCalls, 1);
    expect(harness.adapter.requests, hasLength(2));
  });

  test(
    '5 concurrent 401s share 1 refresh, each request retried once',
    () async {
      await setUpSignedIn(
        handler: (RequestOptions r) async => r.extra[authRetriedKey] == true
            ? const CannedResponse(200, <String, Object?>{})
            : CannedResponse(401, problemJson(401, 'UNAUTHENTICATED')),
      );
      harness.oidc.refreshGate = Completer<void>();
      final List<Future<Response<dynamic>>> calls = <Future<Response<dynamic>>>[
        for (int i = 0; i < 5; i++) dio.get<dynamic>('/me'),
      ];
      await Future<void>.delayed(const Duration(milliseconds: 10));
      harness.oidc.refreshGate!.complete();
      final List<Response<dynamic>> responses = await Future.wait(calls);

      expect(
        responses.every((Response<dynamic> r) => r.statusCode == 200),
        isTrue,
      );
      expect(harness.oidc.refreshCalls, 1);
      expect(harness.adapter.requests, hasLength(10));
    },
  );

  test('401 after the retry expires the session', () async {
    await setUpSignedIn(
      handler: (_) async =>
          CannedResponse(401, problemJson(401, 'UNAUTHENTICATED')),
    );
    container.read(authControllerProvider.notifier).markAuthenticatedResponse();

    await expectLater(dio.get<dynamic>('/me'), throwsA(isA<DioException>()));
    expect(harness.oidc.refreshCalls, 1);
    expect(harness.adapter.requests, hasLength(2));
    expect(
      container.read(authControllerProvider),
      const SignedOut(SignedOutReason.expired),
    );
  });

  test('invalid_grant on refresh -> expired, no retry', () async {
    await setUpSignedIn(
      handler: (_) async =>
          CannedResponse(401, problemJson(401, 'UNAUTHENTICATED')),
    );
    container.read(authControllerProvider.notifier).markAuthenticatedResponse();
    harness.oidc.refreshError = const OidcRefreshRejected();

    await expectLater(dio.get<dynamic>('/me'), throwsA(isA<DioException>()));
    expect(harness.adapter.requests, hasLength(1));
    expect(
      container.read(authControllerProvider),
      const SignedOut(SignedOutReason.expired),
    );
    expect(harness.oidc.accessToken, isNull);
  });

  test('network error during refresh does not sign out', () async {
    await setUpSignedIn(
      handler: (_) async =>
          CannedResponse(401, problemJson(401, 'UNAUTHENTICATED')),
    );
    harness.oidc.refreshError = const OidcNetworkFailure();

    await expectLater(dio.get<dynamic>('/me'), throwsA(isA<DioException>()));
    expect(container.read(authControllerProvider), isA<SignedIn>());
    expect(harness.oidc.accessToken, isNotNull);
  });

  test('403 never refreshes', () async {
    await setUpSignedIn(
      handler: (_) async =>
          CannedResponse(403, problemJson(403, 'SCHOOL_ACCESS_DENIED')),
    );
    await expectLater(dio.get<dynamic>('/me'), throwsA(isA<DioException>()));
    expect(harness.oidc.refreshCalls, 0);
    expect(harness.adapter.requests, hasLength(1));
    expect(container.read(authControllerProvider), isA<SignedIn>());
  });

  test('refresh is timed from expires_in on the monotonic clock', () async {
    await setUpSignedIn(
      handler: (_) async => const CannedResponse(200, <String, Object?>{}),
    );
    await dio.get<dynamic>('/me');
    expect(harness.oidc.refreshCalls, 0);

    harness.clock.advance(const Duration(minutes: 4, seconds: 29));
    await dio.get<dynamic>('/me');
    expect(harness.oidc.refreshCalls, 0);

    harness.clock.advance(const Duration(seconds: 2));
    await dio.get<dynamic>('/me');
    expect(harness.oidc.refreshCalls, 1);
  });

  test('no request leaves when signed out', () async {
    harness = TestHarness();
    container = harness.container();
    await settle(container);
    dio = container.read(schoolApiClientProvider).dio;

    await expectLater(dio.get<dynamic>('/me'), throwsA(isA<DioException>()));
    expect(harness.adapter.requests, isEmpty);
  });

  test('a request stamped by an ended session is rejected, not re-stamped '
      '(S6-08)', () async {
    await setUpSignedIn(
      handler: (_) async => const CannedResponse(200, <String, Object?>{}),
    );
    final int old = container.read(authControllerProvider.notifier).generation;
    await auth(container).signOut();
    await signInNow(container);
    expect(
      container.read(authControllerProvider.notifier).generation,
      isNot(old),
    );

    await expectLater(
      dio.get<dynamic>(
        '/me',
        options: Options(extra: <String, dynamic>{authGenerationKey: old}),
      ),
      throwsA(
        isA<DioException>().having(
          (DioException e) => e.type,
          'type',
          DioExceptionType.cancel,
        ),
      ),
    );
    expect(harness.adapter.requests, isEmpty);
  });

  test('second 401 on a phone: the refresh token is queued and revoked '
      '(S6-03)', () async {
    await setUpSignedIn(
      handler: (_) async =>
          CannedResponse(401, problemJson(401, 'UNAUTHENTICATED')),
    );
    container.read(authControllerProvider.notifier).markAuthenticatedResponse();

    await expectLater(dio.get<dynamic>('/me'), throwsA(isA<DioException>()));
    await Future<void>.delayed(const Duration(milliseconds: 10));

    expect(
      container.read(authControllerProvider),
      const SignedOut(SignedOutReason.expired),
    );
    expect(harness.oidc.revokedTokens, hasLength(1));
    expect(harness.oidc.revokedTokens.single, contains('-refresh-'));
    expect(
      await harness.secureStore.read(AuthStorageKeys.pendingRevoke),
      isNull,
    );
  });

  test(
    'second 401, provider unreachable: the token stays queued (S6-03)',
    () async {
      await setUpSignedIn(
        handler: (_) async =>
            CannedResponse(401, problemJson(401, 'UNAUTHENTICATED')),
      );
      container
          .read(authControllerProvider.notifier)
          .markAuthenticatedResponse();
      harness.oidc.revokeError = const OidcNetworkFailure();

      await expectLater(dio.get<dynamic>('/me'), throwsA(isA<DioException>()));
      await Future<void>.delayed(const Duration(milliseconds: 10));

      expect(
        await harness.secureStore.read(AuthStorageKeys.pendingRevoke),
        contains('-refresh-'),
      );
    },
  );

  test('refused refresh (invalid_grant) revokes nothing (S6-03)', () async {
    await setUpSignedIn(
      handler: (_) async =>
          CannedResponse(401, problemJson(401, 'UNAUTHENTICATED')),
    );
    container.read(authControllerProvider.notifier).markAuthenticatedResponse();
    harness.oidc.refreshError = const OidcRefreshRejected();

    await expectLater(dio.get<dynamic>('/me'), throwsA(isA<DioException>()));
    await Future<void>.delayed(const Duration(milliseconds: 10));

    expect(harness.oidc.revokeCalls, 0);
    expect(
      await harness.secureStore.read(AuthStorageKeys.pendingRevoke),
      isNull,
    );
  });
}
