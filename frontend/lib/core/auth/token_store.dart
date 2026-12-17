import 'package:oidc_core/oidc_core.dart';

import '../storage/key_value_store.dart';

/// The only place OIDC tokens and sign-in request data are stored (ADR-021).
///
/// It implements the library's [OidcStore] and routes each namespace:
/// - mobile ([TokenStore.mobile]): tokens, nonce and PKCE verifier go to the
///   secure (keychain/keystore) store; request state and discovery stay in
///   memory;
/// - web ([TokenStore.web]): tokens stay in memory only; the pending
///   request (state, nonce, PKCE verifier) goes to `sessionStorage`, because
///   the top-level redirect reloads the page. The library deletes them after
///   one use; [clearAll] also removes them.
///
/// Never SharedPreferences or `localStorage`.
class TokenStore implements OidcStore {
  TokenStore._({
    required this._tokens,
    required this._requests,
    required this._memory,
    required this._web,
  });

  /// Mobile: [secure] is the platform secure storage.
  factory TokenStore.mobile(KeyValueStore secure) => TokenStore._(
    tokens: secure,
    requests: MemoryKeyValueStore(),
    memory: MemoryKeyValueStore(),
    web: false,
  );

  /// Web: tokens in memory, pending request data in [session].
  factory TokenStore.web(KeyValueStore session, {KeyValueStore? memory}) {
    final KeyValueStore tokens = memory ?? MemoryKeyValueStore();
    return TokenStore._(
      tokens: tokens,
      requests: session,
      memory: tokens,
      web: true,
    );
  }

  static const String _prefix = 'oidc.';

  final KeyValueStore _tokens;
  final KeyValueStore _requests;
  final KeyValueStore _memory;
  final bool _web;

  static bool _isRequestSecret(String key) =>
      key == OidcConstants_AuthParameters.nonce ||
      key.startsWith('${OidcConstants_AuthParameters.codeVerifier}.');

  KeyValueStore _backend(OidcStoreNamespace namespace, String key) {
    switch (namespace) {
      case OidcStoreNamespace.secureTokens:
        if (_web) {
          return _isRequestSecret(key) ? _requests : _memory;
        }
        return _tokens;
      case OidcStoreNamespace.state:
      case OidcStoreNamespace.stateResponse:
      case OidcStoreNamespace.session:
      case OidcStoreNamespace.request:
        return _requests;
      case OidcStoreNamespace.discoveryDocument:
        return _memory;
    }
  }

  Iterable<KeyValueStore> _backends(OidcStoreNamespace namespace) {
    final Set<KeyValueStore> all = <KeyValueStore>{
      _backend(namespace, ''),
      _backend(namespace, OidcConstants_AuthParameters.nonce),
    };
    return all;
  }

  static String _keyPrefix(OidcStoreNamespace namespace, String? managerId) =>
      '$_prefix${namespace.value}.${managerId ?? ''}.';

  @override
  Future<void> init() async {}

  @override
  Future<Set<String>> getAllKeys(
    OidcStoreNamespace namespace, {
    String? managerId,
  }) async {
    final String prefix = _keyPrefix(namespace, managerId);
    final Set<String> result = <String>{};
    for (final KeyValueStore store in _backends(namespace)) {
      for (final String key in await store.keys()) {
        if (key.startsWith(prefix)) {
          result.add(key.substring(prefix.length));
        }
      }
    }
    return result;
  }

  @override
  Future<Map<String, String>> getMany(
    OidcStoreNamespace namespace, {
    required Set<String> keys,
    String? managerId,
  }) async {
    final String prefix = _keyPrefix(namespace, managerId);
    final Map<String, String> result = <String, String>{};
    for (final String key in keys) {
      final String? value = await _backend(namespace, key).read('$prefix$key');
      if (value != null) {
        result[key] = value;
      }
    }
    return result;
  }

  @override
  Future<void> setMany(
    OidcStoreNamespace namespace, {
    required Map<String, String> values,
    String? managerId,
  }) async {
    final String prefix = _keyPrefix(namespace, managerId);
    for (final MapEntry<String, String> entry in values.entries) {
      await _backend(
        namespace,
        entry.key,
      ).write('$prefix${entry.key}', entry.value);
    }
  }

  @override
  Future<void> removeMany(
    OidcStoreNamespace namespace, {
    required Set<String> keys,
    String? managerId,
  }) async {
    final String prefix = _keyPrefix(namespace, managerId);
    for (final String key in keys) {
      await _backend(namespace, key).delete('$prefix$key');
    }
  }

  /// Removes every pending sign-in request: state, stored response, nonce
  /// and PKCE verifier (a rejected or consumed authorization response).
  /// Tokens are kept.
  Future<void> clearPendingRequests() async {
    final List<String> requestPrefixes = <String>[
      for (final OidcStoreNamespace ns in <OidcStoreNamespace>[
        OidcStoreNamespace.state,
        OidcStoreNamespace.stateResponse,
      ])
        '$_prefix${ns.value}.',
    ];
    final String secretPrefix =
        '$_prefix${OidcStoreNamespace.secureTokens.value}.';
    for (final KeyValueStore store in <KeyValueStore>{
      _tokens,
      _requests,
      _memory,
    }) {
      for (final String key in await store.keys()) {
        final bool request = requestPrefixes.any(key.startsWith);
        final bool secret =
            key.startsWith(secretPrefix) &&
            (key.endsWith('.${OidcConstants_AuthParameters.nonce}') ||
                key.contains('.${OidcConstants_AuthParameters.codeVerifier}.'));
        if (request || secret) {
          await store.delete(key);
        }
      }
    }
  }

  /// Removes every token and pending sign-in request (sign-out, expiry).
  Future<void> clearAll() async {
    for (final KeyValueStore store in <KeyValueStore>{
      _tokens,
      _requests,
      _memory,
    }) {
      for (final String key in await store.keys()) {
        if (key.startsWith(_prefix)) {
          await store.delete(key);
        }
      }
    }
  }
}
