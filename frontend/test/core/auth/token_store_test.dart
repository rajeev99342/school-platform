import 'package:flutter_test/flutter_test.dart';
import 'package:oidc_core/oidc_core.dart';
import 'package:school_platform/core/auth/token_store.dart';
import 'package:school_platform/core/storage/key_value_store.dart';

void main() {
  Future<void> writeEverything(TokenStore store) async {
    await store.set(
      OidcStoreNamespace.secureTokens,
      key: 'current_token',
      value: 'secret-access',
      managerId: 'm',
    );
    await store.setCurrentNonce('secret-nonce');
    await store.setStateCodeVerifier(state: 's1', codeVerifier: 'secret-pkce');
    await store.setStateData(state: 's1', stateData: '{"state":"s1"}');
    await store.set(
      OidcStoreNamespace.discoveryDocument,
      key: 'doc',
      value: '{}',
    );
  }

  test('mobile: tokens, nonce and verifier go only to secure storage; '
      'nothing token-like elsewhere', () async {
    final MemoryKeyValueStore secure = MemoryKeyValueStore();
    final TokenStore store = TokenStore.mobile(secure);

    await writeEverything(store);

    final Iterable<String> secureValues = secure.values.values;
    expect(secureValues, contains('secret-access'));
    expect(secureValues, contains('secret-nonce'));
    expect(secureValues, contains('secret-pkce'));
    // Request state and discovery stay in memory, not in secure storage.
    expect(secureValues, isNot(contains('{}')));
    expect(
      await store.getMany(
        OidcStoreNamespace.secureTokens,
        keys: <String>{'current_token'},
        managerId: 'm',
      ),
      <String, String>{'current_token': 'secret-access'},
    );
  });

  test('web: tokens only in memory; sessionStorage holds only the pending '
      'request (state, nonce, verifier)', () async {
    final MemoryKeyValueStore session = MemoryKeyValueStore();
    final MemoryKeyValueStore memory = MemoryKeyValueStore();
    final TokenStore store = TokenStore.web(session, memory: memory);

    await writeEverything(store);

    expect(memory.values.values, contains('secret-access'));
    expect(session.values.values, isNot(contains('secret-access')));
    expect(
      session.values.values,
      containsAll(<String>['secret-nonce', 'secret-pkce', '{"state":"s1"}']),
    );
    expect(
      await store.getAllKeys(OidcStoreNamespace.secureTokens),
      containsAll(<String>['nonce', 'code_verifier.s1']),
    );
  });

  test('clearAll removes every token and pending request', () async {
    final MemoryKeyValueStore session = MemoryKeyValueStore();
    final MemoryKeyValueStore memory = MemoryKeyValueStore();
    final TokenStore store = TokenStore.web(session, memory: memory);
    await session.write('auth.forceLogin', '1');
    await writeEverything(store);

    await store.clearAll();

    expect(memory.values, isEmpty);
    expect(session.values, <String, String>{'auth.forceLogin': '1'});
  });

  test('verifier removal deletes it (single use)', () async {
    final MemoryKeyValueStore secure = MemoryKeyValueStore();
    final TokenStore store = TokenStore.mobile(secure);
    await store.setStateCodeVerifier(state: 's1', codeVerifier: 'secret-pkce');

    await store.setStateCodeVerifier(state: 's1', codeVerifier: null);

    expect(await store.getStateCodeVerifier('s1'), isNull);
    expect(secure.values, isEmpty);
  });
}
