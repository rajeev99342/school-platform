import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../features/welcome/presentation/welcome_screen.dart';

final GoRouter _router = GoRouter(
  initialLocation: '/',
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) =>
          const WelcomeScreen(),
    ),
  ],
);

class SchoolPlatformApp extends StatelessWidget {
  const SchoolPlatformApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'School Platform',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2457A7)),
        scaffoldBackgroundColor: const Color(0xFFF6F8FC),
      ),
      routerConfig: _router,
    );
  }
}
