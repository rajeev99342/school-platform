import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/config/app_config.dart';
import 'app/school_platform_app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // Fail fast when API_BASE_URL is missing for this build.
  AppConfig.apiBaseUrl;
  runApp(const ProviderScope(child: SchoolPlatformApp()));
}
