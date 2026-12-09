import 'package:library_frontend/core/home_screen.dart';
import 'package:library_frontend/features/books/presentation/screens/books_screen.dart';
import 'package:library_frontend/features/profile/presentation/screens/setting_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../core/widgets/main_shell.dart';
import '../../features/auth/presentation/auth_provider.dart';

import 'package:library_frontend/features/books/presentation/screens/cart_screen.dart';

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
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            MainShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [GoRoute(path: '/', builder: (c, s) => const BooksScreen())],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(path: '/orders', builder: (c, s) => const Screen()),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(path: '/profile', builder: (c, s) => const SettingScreen()),
            ],
          ),
        ],
        
      ),

      GoRoute(path: '/cart', builder: (c, s) => const CartScreen()),
      
    ],
    errorBuilder: (context, state) =>
        Scaffold(body: Center(child: Text('Page not found: ${state.uri}'))),
  );
}
