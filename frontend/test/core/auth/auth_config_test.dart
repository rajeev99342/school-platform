import 'package:flutter_test/flutter_test.dart';
import 'package:school_platform/core/auth/auth_config.dart';
import 'package:school_platform/core/config/app_config.dart';

void main() {
  AuthConfig resolve({
    String issuer = '',
    String clientId = '',
    String redirect = '',
    String postLogout = '',
    bool isWeb = false,
    bool isDebug = false,
    bool isRelease = false,
  }) => AuthConfig.resolve(
    issuer: issuer,
    clientId: clientId,
    redirectUri: redirect,
    postLogoutUri: postLogout,
    isWeb: isWeb,
    isDebug: isDebug,
    isRelease: isRelease,
  );

  const String httpsIssuer = 'https://idp.example.invalid/realms/school';

  test('debug web uses the local Compose defaults', () {
    final AuthConfig config = resolve(isWeb: true, isDebug: true);
    expect(config.issuer.toString(), AuthConfig.localIssuer);
    expect(config.clientId, 'school-platform-app');
    expect(
      config.redirectUri.toString(),
      'http://localhost:3000/auth/callback',
    );
    expect(config.postLogoutRedirectUri.toString(), 'http://localhost:3000/');
  });

  test('a missing OIDC_* define fails fast outside debug web', () {
    expect(
      () => resolve(isWeb: true, isRelease: true),
      throwsA(
        isA<MissingAuthConfigException>().having(
          (MissingAuthConfigException e) => e.defineName,
          'define',
          'OIDC_ISSUER',
        ),
      ),
    );
    expect(
      () => resolve(isDebug: true, issuer: httpsIssuer),
      throwsA(
        isA<MissingAuthConfigException>().having(
          (MissingAuthConfigException e) => e.defineName,
          'define',
          'OIDC_CLIENT_ID',
        ),
      ),
    );
    expect(
      () => resolve(
        isDebug: true,
        issuer: httpsIssuer,
        clientId: 'c',
        redirect: 'com.acme.schoolplatform:/oauth2redirect',
      ),
      throwsA(isA<MissingAuthConfigException>()),
    );
  });

  test('release rejects an http issuer', () {
    expect(
      () => resolve(
        issuer: 'http://idp.example.invalid/realms/school',
        clientId: 'c',
        redirect: 'com.acme.schoolplatform:/oauth2redirect',
        postLogout: 'com.acme.schoolplatform:/logout',
        isRelease: true,
      ),
      throwsA(isA<InvalidConfigUrlException>()),
    );
  });

  test('release mobile config with https issuer and app scheme is valid', () {
    final AuthConfig config = resolve(
      issuer: httpsIssuer,
      clientId: 'school-platform-app',
      redirect: 'com.acme.schoolplatform:/oauth2redirect',
      postLogout: 'com.acme.schoolplatform:/logout',
      isRelease: true,
    );
    expect(config.issuer.scheme, 'https');
  });

  test('release web requires https redirect URIs', () {
    expect(
      () => resolve(
        issuer: httpsIssuer,
        clientId: 'c',
        redirect: 'http://app.example.invalid/auth/callback',
        postLogout: 'https://app.example.invalid/',
        isWeb: true,
        isRelease: true,
      ),
      throwsA(isA<InvalidConfigUrlException>()),
    );
  });

  test('mobile redirect must be an app scheme, not http or javascript', () {
    for (final String bad in <String>[
      'http://localhost:3000/auth/callback',
      'javascript:alert(1)',
      'no-scheme',
    ]) {
      expect(
        () => resolve(
          issuer: httpsIssuer,
          clientId: 'c',
          redirect: bad,
          postLogout: 'com.acme.schoolplatform:/logout',
        ),
        throwsA(isA<InvalidConfigUrlException>()),
        reason: bad,
      );
    }
  });

  test('release rejects an http API base URL', () {
    expect(
      () => AppConfig.resolveApiBaseUrl(
        define: 'http://api.example.invalid/api/v1',
        isWeb: false,
        isDebug: false,
        isRelease: true,
      ),
      throwsA(isA<InvalidConfigUrlException>()),
    );
    expect(
      AppConfig.resolveApiBaseUrl(
        define: 'https://api.example.invalid/api/v1',
        isWeb: false,
        isDebug: false,
        isRelease: true,
      ),
      'https://api.example.invalid/api/v1',
    );
  });

  test('API base URL must be an absolute http(s) URL', () {
    for (final String bad in <String>[
      'api.example.invalid/api/v1',
      'ftp://api.example.invalid/api/v1',
      'https://user:pw@api.example.invalid/api/v1',
    ]) {
      expect(
        () => AppConfig.resolveApiBaseUrl(
          define: bad,
          isWeb: false,
          isDebug: true,
        ),
        throwsA(isA<InvalidConfigUrlException>()),
        reason: bad,
      );
    }
  });

  test('error messages name the define, never a value', () {
    expect(
      const MissingAuthConfigException('OIDC_ISSUER').toString(),
      contains('--dart-define=OIDC_ISSUER'),
    );
  });
}
