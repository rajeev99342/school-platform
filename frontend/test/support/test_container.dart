import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:school_platform/app/pending_location.dart';
import 'package:school_platform/core/auth/auth_controller.dart';
import 'package:school_platform/core/auth/auth_providers.dart';
import 'package:school_platform/core/auth/auth_state.dart';
import 'package:school_platform/core/auth/token_store.dart';
import 'package:school_platform/core/network/api_client_provider.dart';
import 'package:school_platform/core/storage/key_value_store.dart';

import 'fake_http_adapter.dart';
import 'fake_oidc_client.dart';

const String testApiBase = 'https://api.example.invalid/api/v1';

/// Controllable monotonic clock.
class FakeClock {
  Duration now = Duration.zero;

  void advance(Duration by) => now += by;
}

/// Everything a test needs, built with fakes only.
class TestHarness {
  TestHarness({
    FakeHttpAdapter? adapter,
    FakeOidcClient? oidc,
    FakeOidcClient Function(TokenStore store)? oidcFor,
    this.isWeb = false,
    this.storageDelay = Duration.zero,
    this._webCallback,
    this._initialPending,
  }) : adapter = adapter ?? FakeHttpAdapter(<CannedResponse>[]) {
    tokenStore = isWeb
        ? TokenStore.web(sessionStore, memory: tokenMemory)
        : TokenStore.mobile(secureStore);
    this.oidc =
        oidc ?? oidcFor?.call(tokenStore) ?? FakeOidcClient(isWeb: isWeb);
  }

  final FakeHttpAdapter adapter;
  late final FakeOidcClient oidc;
  final bool isWeb;

  /// Makes every app-store read and write take this long (races).
  final Duration storageDelay;
  final Uri? _webCallback;
  final String? _initialPending;
  final FakeClock clock = FakeClock();

  /// Mobile secure storage stand-in (tokens, flags, preference).
  final MemoryKeyValueStore secureStore = MemoryKeyValueStore();

  /// Web `sessionStorage` stand-in.
  final MemoryKeyValueStore sessionStore = MemoryKeyValueStore();

  /// Web token memory.
  final MemoryKeyValueStore tokenMemory = MemoryKeyValueStore();
  late final TokenStore tokenStore;
  int imageCacheClears = 0;

  KeyValueStore get appStore {
    final KeyValueStore store = isWeb ? sessionStore : secureStore;
    return storageDelay == Duration.zero
        ? store
        : _SlowStore(store, storageDelay);
  }

  List<Override> get overrides => [
    apiBaseUrlProvider.overrideWithValue(testApiBase),
    httpClientAdapterProvider.overrideWithValue(adapter),
    oidcClientProvider.overrideWithValue(oidc),
    tokenStoreProvider.overrideWithValue(tokenStore),
    appKeyValueStoreProvider.overrideWithValue(appStore),
    authEnvironmentProvider.overrideWithValue(AuthEnvironment(isWeb: isWeb)),
    monotonicClockProvider.overrideWithValue(() => clock.now),
    initialWebCallbackProvider.overrideWithValue(_webCallback),
    initialPendingLocationProvider.overrideWithValue(_initialPending),
    clearImageCacheProvider.overrideWithValue(() => imageCacheClears++),
  ];

  /// A container with Riverpod auto-retry disabled, like the app.
  ProviderContainer container() {
    final ProviderContainer container = ProviderContainer(
      retry: (_, _) => null,
      overrides: overrides,
    );
    addTearDown(container.dispose);
    return container;
  }
}

AuthController auth(ProviderContainer c) =>
    c.read(authControllerProvider.notifier);

/// Lets the start-up restore run and returns the state.
Future<AuthState> settle(ProviderContainer c) async {
  c.read(authControllerProvider);
  for (int i = 0; i < 10; i++) {
    await Future<void>.delayed(Duration.zero);
  }
  return c.read(authControllerProvider);
}

/// Restores (nothing stored) and signs in interactively.
Future<void> signInNow(ProviderContainer c) async {
  await settle(c);
  await auth(c).signIn();
}

class _SlowStore implements KeyValueStore {
  _SlowStore(this._inner, this._delay);

  final KeyValueStore _inner;
  final Duration _delay;

  Future<void> _wait() => Future<void>.delayed(_delay);

  @override
  Future<String?> read(String key) async {
    // Like a slow platform channel: the value is read now, delivered later.
    final String? value = await _inner.read(key);
    await _wait();
    return value;
  }

  @override
  Future<void> write(String key, String value) async {
    await _wait();
    await _inner.write(key, value);
  }

  @override
  Future<void> delete(String key) async {
    await _wait();
    await _inner.delete(key);
  }

  @override
  Future<Set<String>> keys() async {
    await _wait();
    return _inner.keys();
  }
}
