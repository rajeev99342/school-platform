import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../auth/auth_controller.dart';
import '../auth/auth_providers.dart';
import '../auth/auth_state.dart';
import '../storage/key_value_store.dart';

/// The only persisted tenancy preference: the last selected school id
/// (ADR-022). Mobile: secure storage; web: `sessionStorage`. It is a hint:
/// honoured only if `/me` lists the school, and wiped on sign-out and
/// expiry (user-scoped key, see [AuthStorageKeys.userPrefix]).
class SchoolPreferenceStore {
  SchoolPreferenceStore(this._store);

  final KeyValueStore _store;

  static const String key = '${AuthStorageKeys.userPrefix}lastSchoolId';

  Future<int?> read() async {
    final String? raw = await _store.read(key);
    final int? id = raw == null ? null : int.tryParse(raw);
    return id != null && id > 0 ? id : null;
  }

  Future<void> write(int schoolId) => _store.write(key, '$schoolId');

  Future<void> clear() => _store.delete(key);
}

final Provider<SchoolPreferenceStore> schoolPreferenceStoreProvider =
    Provider<SchoolPreferenceStore>(
      (Ref ref) => SchoolPreferenceStore(ref.watch(appKeyValueStoreProvider)),
    );

/// The stored preference, read once per session (null when signed out).
final FutureProvider<int?> schoolPreferenceProvider = FutureProvider<int?>((
  Ref ref,
) async {
  final SessionKey? key = ref.watch(sessionKeyProvider);
  if (key == null) {
    return null;
  }
  try {
    return await ref.read(schoolPreferenceStoreProvider).read();
  } on Object {
    return null;
  }
});
