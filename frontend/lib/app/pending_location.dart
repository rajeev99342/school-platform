import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/auth/auth_controller.dart';
import '../core/auth/auth_providers.dart';
import 'routes.dart';

/// A location to open after sign-in (deep link, or the page before a web
/// reload). Only internal route-table paths are kept (see
/// [sanitizePendingLocation]). Persisted in the app store so it survives the
/// web top-level redirect; user-scoped, so wiped on sign-out.
class PendingLocation {
  PendingLocation(this._ref, String? initial)
    : _value = sanitizePendingLocation(initial);

  final Ref _ref;
  String? _value;

  static const String storageKey =
      '${AuthStorageKeys.userPrefix}pendingLocation';

  String? get value => _value;

  void save(String location) {
    final String? valid = sanitizePendingLocation(location);
    if (valid == null || valid == _value) {
      return;
    }
    _value = valid;
    unawaited(_write(valid));
  }

  void clear() {
    if (_value == null) {
      return;
    }
    _value = null;
    unawaited(_write(null));
  }

  Future<void> _write(String? value) async {
    try {
      final store = _ref.read(appKeyValueStoreProvider);
      if (value == null) {
        await store.delete(storageKey);
      } else {
        await store.write(storageKey, value);
      }
    } on Object {
      // Losing it only means landing on the home page.
    }
  }
}

/// Value read at start-up (web) before the first frame; null otherwise.
final Provider<String?> initialPendingLocationProvider = Provider<String?>(
  (Ref ref) => null,
);

final Provider<PendingLocation> pendingLocationProvider =
    Provider<PendingLocation>(
      (Ref ref) =>
          PendingLocation(ref, ref.read(initialPendingLocationProvider)),
    );
