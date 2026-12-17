import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:logging/logging.dart';
import 'package:material_ui/material_ui.dart';

import 'app/pending_location.dart';
import 'app/school_platform_app.dart';
import 'core/auth/auth_config.dart';
import 'core/auth/auth_providers.dart';
import 'core/auth/token_store.dart';
import 'core/auth/web_callback.dart';
import 'core/config/app_config.dart';
import 'core/platform/browser_location.dart';
import 'core/storage/install_marker.dart';
import 'core/storage/key_value_store.dart';
import 'core/storage/secure_key_value_store.dart';
import 'core/storage/session_storage_key_value_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Library logging (package:logging, used by package:oidc) is off in
  // release; no log listener is ever attached, so nothing is printed.
  Logger.root.level = kReleaseMode ? Level.OFF : Level.WARNING;
  // Fail fast when API_BASE_URL or an OIDC_* define is missing or invalid.
  AppConfig.apiBaseUrl;
  final AuthConfig authConfig = AuthConfig.current;

  final KeyValueStore appStore;
  final TokenStore tokenStore;
  Uri? callback;
  String? pending;
  if (kIsWeb) {
    usePathUrlStrategy();
    final SessionStorageKeyValueStore session = SessionStorageKeyValueStore();
    appStore = session;
    tokenStore = TokenStore.web(session);
    // Remove code and state from the address bar and history at once.
    callback = captureWebCallback(
      Uri.base,
      authConfig.redirectUri,
      replaceBrowserUrl,
    );
    pending = await session.read(PendingLocation.storageKey);
  } else {
    final SecureKeyValueStore secure = SecureKeyValueStore();
    if (await markInstalledIfFirstLaunch()) {
      await secure.wipe(); // Keychain items can outlive an uninstall.
    }
    appStore = secure;
    tokenStore = TokenStore.mobile(secure);
  }

  runApp(
    ProviderScope(
      // Riverpod 3 retries failed providers by default; retries here are
      // user-initiated only (ADR-021).
      retry: (_, _) => null,
      overrides: [
        authConfigProvider.overrideWithValue(authConfig),
        appKeyValueStoreProvider.overrideWithValue(appStore),
        tokenStoreProvider.overrideWithValue(tokenStore),
        initialWebCallbackProvider.overrideWithValue(callback),
        initialPendingLocationProvider.overrideWithValue(pending),
      ],
      child: const SchoolPlatformApp(),
    ),
  );
}
