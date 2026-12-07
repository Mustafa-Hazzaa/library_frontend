import 'package:library_frontend/features/books/presentation/screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../core/widgets/main_shell.dart';
import '../../features/auth/presentation/auth_provider.dart';

GoRouter createRouter({
  required Listenable refresh,
  required AuthState Function() readAuth,
}) {
  return GoRouter(
    initialLocation: '/splash',
    refreshListenable: refresh,

    redirect: (context, state) {
      final auth = readAuth();
      final path = state.uri.path;
      final isSplash = path == '/splash';
      final isPublic = const [
        '/login',
        '/register',
        '/forgot-password',
      ].contains(path);

      switch (auth.status) {
        case AuthStatus.unknown:
          return isSplash ? null : '/splash';

        case AuthStatus.unauthenticated:
          if (isPublic) return null;
          if (isSplash) return '/login';
          return '/login?from=${Uri.encodeComponent(state.uri.toString())}';

        case AuthStatus.authenticated:
          if (isSplash || isPublic) {
            return state.uri.queryParameters['from'] ?? '/';
          }
          return null;
      }
    },
    routes: [
      // GoRoute(path: '/splash', builder: (c, s) => const SplashScreen()),
      // GoRoute(path: '/', builder: (c, s) => const HomeScreen()),
      // GoRoute(path: '/login', builder: (c, s) => const LoginScreen()),

      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            MainShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [GoRoute(path: '/', builder: (c, s) => const Screen())],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(path: '/search', builder: (c, s) => const Screen()),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                builder: (c, s) => const Screen(),
              ),
            ],
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) =>
        Scaffold(body: Center(child: Text('Page not found: ${state.uri}'))),
  );
}
