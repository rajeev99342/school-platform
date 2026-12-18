import 'package:web/web.dart' as web;

import 'key_value_store.dart';

/// Web `sessionStorage` (one tab, cleared when the tab closes). Holds only
/// the pending sign-in request, session flags and the last school id; never
/// access, refresh or ID tokens (ADR-021).
class SessionStorageKeyValueStore implements KeyValueStore {
  static const String _prefix = 'sp.';

  web.Storage get _storage => web.window.sessionStorage;

  @override
  Future<String?> read(String key) async => _storage.getItem('$_prefix$key');

  @override
  Future<void> write(String key, String value) async =>
      _storage.setItem('$_prefix$key', value);

  @override
  Future<void> delete(String key) async => _storage.removeItem('$_prefix$key');

  @override
  Future<Set<String>> keys() async {
    final Set<String> result = <String>{};
    for (int i = 0; i < _storage.length; i++) {
      final String? key = _storage.key(i);
      if (key != null && key.startsWith(_prefix)) {
        result.add(key.substring(_prefix.length));
      }
    }
    return result;
  }
}
