import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'key_value_store.dart';

/// Mobile store backed by the platform keychain (iOS) or keystore-encrypted
/// storage (Android) (ADR-021).
///
/// iOS items are device-only (`first_unlock_this_device`) and never synced
/// to iCloud. When the storage cannot be read (for example after a restore
/// to another device) everything is wiped and treated as empty.
class SecureKeyValueStore implements KeyValueStore {
  SecureKeyValueStore([FlutterSecureStorage? storage])
    : _storage = storage ?? defaultStorage;

  static const FlutterSecureStorage defaultStorage = FlutterSecureStorage(
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock_this_device,
      synchronizable: false,
    ),
    aOptions: AndroidOptions(),
  );

  final FlutterSecureStorage _storage;

  @override
  Future<String?> read(String key) async {
    try {
      return await _storage.read(key: key);
    } on PlatformException {
      await wipe();
      return null;
    }
  }

  @override
  Future<void> write(String key, String value) =>
      _storage.write(key: key, value: value);

  @override
  Future<void> delete(String key) => _storage.delete(key: key);

  @override
  Future<Set<String>> keys() async {
    try {
      return (await _storage.readAll()).keys.toSet();
    } on PlatformException {
      await wipe();
      return <String>{};
    }
  }

  /// Deletes every item this app stored.
  Future<void> wipe() async {
    try {
      await _storage.deleteAll();
    } on PlatformException {
      // Nothing more can be done; reads keep failing closed.
    }
  }
}
