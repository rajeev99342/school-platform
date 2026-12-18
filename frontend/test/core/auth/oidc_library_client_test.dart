import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:oidc_core/oidc_core.dart';
import 'package:school_platform/core/auth/auth_config.dart';
import 'package:school_platform/core/auth/oidc_client.dart';
import 'package:school_platform/core/auth/oidc_library_client.dart';
import 'package:school_platform/core/auth/token_store.dart';
import 'package:school_platform/core/storage/key_value_store.dart';

void main() {
  final AuthConfig config = AuthConfig(
    issuer: Uri.parse('https://idp.example.invalid/realms/test'),
    clientId: 'school-platform-app',
    redirectUri: Uri.parse('com.acme.schoolplatform:/oauth2redirect'),
    postLogoutRedirectUri: Uri.parse('com.acme.schoolplatform:/logout'),
  );

  test('end-session URL carries id_token_hint, client_id and the exact '
      'post_logout_redirect_uri', () {
    final Uri endpoint = Uri.parse(
      'https://idp.example.invalid/realms/test/protocol/openid-connect/logout',
    );
    final Uri url = OidcLibraryClient.endSessionRequest(
      config,
      const OidcLogoutHint(idToken: 'id-token-value'),
    ).generateUri(endpoint);

    expect(url.queryParameters['id_token_hint'], 'id-token-value');
    expect(url.queryParameters['client_id'], 'school-platform-app');
    expect(
      url.queryParameters['post_logout_redirect_uri'],
      'com.acme.schoolplatform:/logout',
    );
    expect(url.origin + url.path, endpoint.toString());
  });

  test('prompt=login only when forced; never a login_hint', () {
    final forced = OidcLibraryClient.loginOverrides(forceLogin: true);
    final normal = OidcLibraryClient.loginOverrides(forceLogin: false);
    expect(forced.prompt, <String>['login']);
    expect(forced.loginHint, isNull);
    expect(normal.prompt, isNull);
    expect(normal.loginHint, isNull);
  });

  test('phones request offline_access (ADR-023); the web build never does', () {
    expect(OidcLibraryClient.scopesFor(isWeb: false), <String>[
      'openid',
      'offline_access',
    ]);
    expect(OidcLibraryClient.scopesFor(isWeb: true), <String>['openid']);
    expect(
      OidcLibraryClient.scopesFor(isWeb: true),
      isNot(contains('offline_access')),
    );
  });

  test('iOS uses an ephemeral session; web a same-page redirect', () {
    expect(
      OidcLibraryClient.platformOptions.ios.prefersEphemeralWebBrowserSession,
      isTrue,
    );
    expect(
      OidcLibraryClient.platformOptions.web.navigationMode,
      OidcPlatformSpecificOptions_Web_NavigationMode.samePage,
    );
  });

  group('completeRedirect (real store, no network)', () {
    late MemoryKeyValueStore session;
    late TokenStore store;
    late OidcLibraryClient client;

    setUp(() {
      session = MemoryKeyValueStore();
      store = TokenStore.web(session);
      client = OidcLibraryClient(config: config, store: store, isWeb: true);
    });

    test('ignored when no request is pending', () async {
      expect(
        await client.completeRedirect(
          Uri.parse('http://localhost:3000/auth/callback?code=c&state=s1'),
        ),
        isNull,
      );
    });

    Future<void> seedPending(String state) async {
      await store.setStateData(state: state, stateData: '{}');
      await store.setStateCodeVerifier(state: state, codeVerifier: 'v');
      await store.setCurrentNonce('n');
      await store.setStateResponseData(state: state, stateData: 'x');
    }

    test('a state that matches no pending request is rejected and the '
        'pending request (state, response, nonce, verifier) is deleted '
        '(S6-05)', () async {
      await seedPending('s1');
      expect(session.values.keys, isNotEmpty);

      await expectLater(
        client.completeRedirect(
          Uri.parse('http://localhost:3000/auth/callback?code=c&state=evil'),
        ),
        throwsA(isA<OidcCallbackRejected>()),
      );
      expect(
        session.values.keys.where((String k) => k.startsWith('oidc.')),
        isEmpty,
      );
      expect(await store.getStateCodeVerifier('s1'), isNull);
      expect(await store.getCurrentNonce(), isNull);
    });

    test('matching state but the response fails validation: rejected, and '
        'every pending-request key and the nonce are gone (V6-05)', () async {
      const String issuer = 'https://idp.example.invalid/realms/test';
      final MockClient provider = MockClient((http.Request r) async {
        if (r.url.path.endsWith('/.well-known/openid-configuration')) {
          return http.Response(
            jsonEncode(<String, Object?>{
              'issuer': issuer,
              'authorization_endpoint': '$issuer/protocol/openid-connect/auth',
              'token_endpoint': '$issuer/protocol/openid-connect/token',
              'jwks_uri': '$issuer/protocol/openid-connect/certs',
              'end_session_endpoint': '$issuer/protocol/openid-connect/logout',
              'response_types_supported': <String>['code'],
              'subject_types_supported': <String>['public'],
              'id_token_signing_alg_values_supported': <String>['RS256'],
            }),
            200,
            headers: <String, String>{'content-type': 'application/json'},
          );
        }
        if (r.url.path.endsWith('/certs')) {
          return http.Response('{"keys":[]}', 200);
        }
        // Token endpoint: an ID token that cannot validate (bad signature,
        // nonce, aud).
        return http.Response(
          jsonEncode(<String, Object?>{
            'access_token': 'a',
            'token_type': 'Bearer',
            'id_token': 'eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJ4In0.c2ln',
            'expires_in': 300,
          }),
          200,
          headers: <String, String>{'content-type': 'application/json'},
        );
      });
      final OidcLibraryClient webClient = OidcLibraryClient(
        config: AuthConfig(
          issuer: Uri.parse(issuer),
          clientId: 'school-platform-app',
          redirectUri: Uri.parse('http://localhost:3000/auth/callback'),
          postLogoutRedirectUri: Uri.parse('http://localhost:3000/'),
        ),
        store: store,
        isWeb: true,
        httpClient: provider,
        networkTimeout: const Duration(seconds: 5),
      );
      await seedPending('s1');
      expect(await store.getCurrentNonce(), 'n');

      await expectLater(
        webClient.completeRedirect(
          Uri.parse('http://localhost:3000/auth/callback?code=c&state=s1'),
        ),
        throwsA(isA<OidcCallbackRejected>()),
      );

      expect(
        session.values.keys.where((String k) => k.startsWith('oidc.')),
        isEmpty,
      );
      expect(await store.getCurrentNonce(), isNull);
      expect(await store.getStateCodeVerifier('s1'), isNull);
    });

    test('a response without state is rejected and the pending request is '
        'deleted', () async {
      await seedPending('s1');
      await expectLater(
        client.completeRedirect(
          Uri.parse('http://localhost:3000/auth/callback?code=c'),
        ),
        throwsA(isA<OidcCallbackRejected>()),
      );
      expect(
        session.values.keys.where((String k) => k.startsWith('oidc.')),
        isEmpty,
      );
    });

    test('tokens are not touched by clearing pending requests', () async {
      final MemoryKeyValueStore memory = MemoryKeyValueStore();
      final TokenStore web = TokenStore.web(session, memory: memory);
      await web.setMany(
        OidcStoreNamespace.secureTokens,
        values: <String, String>{'refreshToken': 'r'},
      );
      await web.clearPendingRequests();
      expect(memory.values, isNotEmpty);
    });
  });

  group('provider calls are bounded (S6-06)', () {
    late int calls;
    late OidcLibraryClient client;

    setUp(() {
      calls = 0;
      // The provider never answers.
      final MockClient hanging = MockClient((http.Request _) {
        calls++;
        return Completer<http.Response>().future;
      });
      client = OidcLibraryClient(
        config: config,
        store: TokenStore.mobile(MemoryKeyValueStore()),
        isWeb: false,
        httpClient: hanging,
        networkTimeout: const Duration(milliseconds: 50),
      );
    });

    test(
      'discovery (start-up restore) times out as a network failure',
      () async {
        await expectLater(
          client.restore().timeout(const Duration(seconds: 5)),
          throwsA(isA<OidcNetworkFailure>()),
        );
        expect(calls, greaterThan(0));
      },
    );

    test('revocation times out as a network failure (the token stays '
        'queued by the controller)', () async {
      await expectLater(
        client.revoke('refresh').timeout(const Duration(seconds: 5)),
        throwsA(isA<OidcNetworkFailure>()),
      );
    });

    test('with no refresh running the client reports idle at once, so '
        'sign-in may start (V6-06)', () async {
      expect(
        await client.waitForPendingRefresh().timeout(
          const Duration(seconds: 1),
        ),
        isTrue,
      );
      expect(calls, 0);
    });

    test(
      'refresh without a session is refused without a network call',
      () async {
        await expectLater(
          client.refresh(),
          throwsA(isA<OidcRefreshRejected>()),
        );
        expect(calls, 0);
      },
    );
  });
}
