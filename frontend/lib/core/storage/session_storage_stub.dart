import 'key_value_store.dart';

/// Web `sessionStorage`; unavailable on this platform.
class SessionStorageKeyValueStore implements KeyValueStore {
  SessionStorageKeyValueStore() {
    throw UnsupportedError('sessionStorage is only available on web');
  }

  @override
  Future<String?> read(String key) => throw UnimplementedError();

  @override
  Future<void> write(String key, String value) => throw UnimplementedError();

  @override
  Future<void> delete(String key) => throw UnimplementedError();

  @override
  Future<Set<String>> keys() => throw UnimplementedError();
}
