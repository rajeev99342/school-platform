/// Minimal string key/value storage used for tokens and small session data.
///
/// Implementations: [MemoryKeyValueStore] (web tokens, tests),
/// `SecureKeyValueStore` (mobile, platform keychain/keystore) and
/// `SessionStorageKeyValueStore` (web `sessionStorage`, never tokens).
abstract interface class KeyValueStore {
  Future<String?> read(String key);
  Future<void> write(String key, String value);
  Future<void> delete(String key);
  Future<Set<String>> keys();
}

/// Process-memory store: gone when the app or tab is closed or reloaded.
class MemoryKeyValueStore implements KeyValueStore {
  final Map<String, String> _values = <String, String>{};

  /// Snapshot for tests.
  Map<String, String> get values => Map<String, String>.unmodifiable(_values);

  @override
  Future<String?> read(String key) async => _values[key];

  @override
  Future<void> write(String key, String value) async => _values[key] = value;

  @override
  Future<void> delete(String key) async => _values.remove(key);

  @override
  Future<Set<String>> keys() async => _values.keys.toSet();
}
