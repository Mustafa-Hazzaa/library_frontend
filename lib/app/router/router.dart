import 'package:library_frontend/features/books/presentation/screens/books_screen.dart';
import 'package:library_frontend/features/orders/presentation/screens/orders_screen.dart';
import 'package:library_frontend/features/profile/presentation/screens/setting_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/enums.dart';
import '../../core/widgets/main_shell.dart';
import '../../core/widgets/placeholder_screen.dart';
import '../../features/auth/domain/entities/auth_state.dart';

import '../../features/auth/presentation/pages/complete_profile_page.dart';
import '../../features/auth/presentation/screens/auth_book_screen.dart';
import '../../features/books/domain/entities/book.dart';
import '../../features/books/presentation/screens/book_details_screen.dart';

final ordersNavigatorKey = GlobalKey<NavigatorState>();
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

      final isSplash = path == '/';

      final isPublic = const [
        '/login',
        '/register',
        '/forgot-password',
      ].contains(path);

      switch (auth.status) {
        case AuthStatus.unknown:
          return isSplash ? null : '/';

        case AuthStatus.unauthenticated:
          if (isPublic) return null;
          if (isSplash) return '/login';
          return '/login?from=${Uri.encodeComponent(state.uri.toString())}';

        case AuthStatus.authenticated:
          final onSetup = path == '/complete-profile';
          if (auth.user!.needsSetup) {
            return onSetup ? null : '/complete-profile';
          }
          if (isSplash || isPublic || onSetup) {
            return state.uri.queryParameters['from'] ?? '/';
          }
          return null;
      }
    },
    routes: [
      //Auth
      GoRoute(path: '/login', builder: (c, s) => const AuthBookScreen()),
      GoRoute(
        path: '/register',
        builder: (c, s) => const AuthBookScreen(initialPage: BookPage.signUp),
      ),
      GoRoute(
        path: '/forgot-password',
        builder: (c, s) => const AuthBookScreen(initialPage: BookPage.forgot),
      ),
      GoRoute(
        path: '/complete-profile',
        builder: (c, s) => const CompleteProfilePage(),
      ),

      //tab bar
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
            navigatorKey: ordersNavigatorKey,
            routes: [
              GoRoute(
                path: '/orders',
                builder: (context, state) => OrdersScreen(),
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

      GoRoute(path: '/cart', builder: (c, s) => PlaceholderScreen()),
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
