import 'package:web/web.dart' as web;

/// Replaces the browser URL (history entry included) without a navigation,
/// so an authorization `code` and `state` never stay in the address bar or
/// history (ADR-021).
void replaceBrowserUrl(String path) {
  web.window.history.replaceState(null, '', path);
}
