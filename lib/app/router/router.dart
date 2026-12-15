import 'package:library_frontend/core/home_screen.dart';
import 'package:library_frontend/features/books/presentation/screens/books_screen.dart';
import 'package:library_frontend/features/orders/presentation/orders_screen.dart';
import 'package:library_frontend/features/profile/presentation/screens/setting_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../core/widgets/main_shell.dart';
import '../../features/auth/presentation/auth_provider.dart';

import 'package:library_frontend/features/books/presentation/screens/cart_screen.dart';

import '../../features/books/domain/entities/book.dart' show Book;
import '../../features/books/presentation/screens/book_details_screen.dart';

GoRouter createRouter({
  required Listenable refresh,
  required AuthState Function() readAuth,
}) {
  return GoRouter(
    initialLocation: '/',
    refreshListenable: refresh,

    redirect: (context, state) {
      final auth = readAuth();
      final path = state.uri.path;

      final isPublic = const [
        '/login',
        '/register',
        '/forgot-password',
      ].contains(path);

      switch (auth.status) {
        case AuthStatus.unknown:
          return null;

        case AuthStatus.unauthenticated:
          if (isPublic) return null;

          return '/login?from=${Uri.encodeComponent(state.uri.toString())}';

        case AuthStatus.authenticated:
          if (isPublic) {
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
            routes: [
              GoRoute(
                path: '/',
                builder: (context, state) => const BooksScreen(),
              ),
            ],
          ),

          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/orders',
                builder: (context, state) => const OrdersScreen(),
              ),
            ],
          ),

          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                builder: (context, state) => const SettingScreen(),
              ),
            ],
          ),
        ],
      ),

      GoRoute(path: '/cart', builder: (c, s) => const CartScreen()),
      GoRoute(
        path: '/book/:id',
        builder: (c, s) {
          final book = s.extra as Book;
          return BookDetailsScreen(book: book);
        },
      ),
    ],
    errorBuilder: (context, state) =>
        Scaffold(body: Center(child: Text('Page not found: ${state.uri}'))),
  );
}
