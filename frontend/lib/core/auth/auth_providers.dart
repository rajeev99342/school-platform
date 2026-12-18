import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../storage/key_value_store.dart';
import 'auth_config.dart';
import 'oidc_client.dart';
import 'oidc_library_client.dart';
import 'token_store.dart';

/// Platform facts the auth layer depends on; overridden in tests.
@immutable
class AuthEnvironment {
  const AuthEnvironment({required this.isWeb});

  final bool isWeb;
}

final Provider<AuthEnvironment> authEnvironmentProvider =
    Provider<AuthEnvironment>(
      (Ref ref) => const AuthEnvironment(isWeb: kIsWeb),
    );

final Provider<AuthConfig> authConfigProvider = Provider<AuthConfig>(
  (Ref ref) => AuthConfig.current,
);

/// Small non-token values that must survive a restart (mobile: secure
/// storage) or a same-tab reload (web: `sessionStorage`): the forced-login
/// flag, web session flags, the pending location and the last school id.
/// Overridden in `main.dart` and in tests.
final Provider<KeyValueStore> appKeyValueStoreProvider =
    Provider<KeyValueStore>((Ref ref) => MemoryKeyValueStore());

/// Port: token storage. Overridden in `main.dart` (secure storage on mobile,
/// memory on web) and in tests.
final Provider<TokenStore> tokenStoreProvider = Provider<TokenStore>(
  (Ref ref) => TokenStore.web(MemoryKeyValueStore()),
);

/// Port: the OIDC library. Tests override it with a fake.
final Provider<OidcClient> oidcClientProvider = Provider<OidcClient>(
  (Ref ref) => OidcLibraryClient(
    config: ref.watch(authConfigProvider),
    store: ref.watch(tokenStoreProvider),
    isWeb: ref.watch(authEnvironmentProvider).isWeb,
  ),
);

/// Monotonic time since app start, used for token expiry (never the device
/// wall clock).
final Provider<Duration Function()> monotonicClockProvider =
    Provider<Duration Function()>((Ref ref) {
      final Stopwatch stopwatch = Stopwatch()..start();
      return () => stopwatch.elapsed;
    });

/// The authorization response captured from the URL at web start-up (the
/// URL is already replaced), or null.
final Provider<Uri?> initialWebCallbackProvider = Provider<Uri?>(
  (Ref ref) => null,
);

/// Clears decoded images on sign-out (ADR-021). Overridable for tests.
final Provider<void Function()> clearImageCacheProvider =
    Provider<void Function()>(
      (Ref ref) => () {
        PaintingBinding.instance.imageCache
          ..clear()
          ..clearLiveImages();
      },
    );
