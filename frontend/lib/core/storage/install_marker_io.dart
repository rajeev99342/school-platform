import 'dart:io';

import 'package:path_provider/path_provider.dart';

/// Returns true on the first launch after an install, and records a
/// non-secret marker file in the app sandbox. The iOS keychain survives an
/// uninstall but the sandbox does not, so the caller wipes secure storage
/// when this returns true (ADR-021).
Future<bool> markInstalledIfFirstLaunch() async {
  final Directory dir = await getApplicationSupportDirectory();
  final File marker = File('${dir.path}/.school_platform_installed');
  if (await marker.exists()) {
    return false;
  }
  await dir.create(recursive: true);
  await marker.writeAsString('1', flush: true);
  return true;
}
