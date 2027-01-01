import 'package:library_frontend/app/router/home_entry.dart';
import 'package:library_frontend/app/router/orders_entry.dart';
import 'package:library_frontend/features/books/presentation/screens/books_screen.dart';
import 'package:library_frontend/features/orders/presentation/screens/orders_screen.dart';
import 'package:library_frontend/features/support/presentation/screens/support_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/enums.dart';
import '../../core/widgets/main_shell.dart';
import '../../features/auth/domain/entities/auth_state.dart';

import '../../features/auth/presentation/pages/complete_profile_page.dart';
import '../../features/auth/presentation/screens/auth_book_screen.dart';
import '../../features/books/domain/entities/book.dart';
import '../../features/books/presentation/screens/book_details_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/profile/presentation/screens/setting_screen.dart';
import '../../features/support/presentation/screens/admin_support_chat_screen.dart';
import '../../features/support/presentation/screens/admin_support_screen.dart';
import 'splash_screen.dart';
import '../../features/notifications/presentation/screens/notifications_screen.dart';

import '../../features/cart/presentation/screens/cart_screen.dart';

final ordersNavigatorKey = GlobalKey<NavigatorState>();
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
          return isPublic ? null : '/login';

        case AuthStatus.authenticated:
          final onSetup = path == '/complete-profile';
         if (auth.user!.needsSetup) {
          return onSetup ? null : '/complete-profile';
          }
          if (isSplash || isPublic || onSetup) return '/';
          return null;
        case AuthStatus.offline:
          return isSplash ? null : '/splash';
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
      GoRoute(path: '/splash', builder: (c, s) => const SplashScreen()),

      GoRoute(path: '/splash', builder: (c, s) => const Scaffold()),

      //tab bar
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            MainShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/',
                               builder: (context, state) => const HomeEntry(),
              ),
            ],
          ),

          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/books',
                builder: (context, state) => const BooksScreen(),
              ),
            ],
          ),


          StatefulShellBranch(
            navigatorKey: ordersNavigatorKey,
            routes: [
              GoRoute(
                path: '/orders',
                builder: (context, state) => const OrdersEntry(),
              ),
            ],
          ),

          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                builder: (context, state) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),

      GoRoute(
        path: '/notifications',
        builder: (c, s) => const NotificationsScreen(),
      ),

      GoRoute(
        path: '/support',
        builder: (context, state) => const SupportScreen(),
      ),
      GoRoute(path: '/cart', builder: (c, s) => const CartScreen()),
      GoRoute(path: '/settings', builder: (c, s) => const SettingScreen()),
      GoRoute(
        path: '/book/:id',
        builder: (c, s) {
          final book = s.extra as Book;
          return BookDetailsScreen(book: book);
        },
      ),

      GoRoute(
        path: '/admin/support',
        builder: (context, state) => const AdminSupportScreen(),
      ),
      GoRoute(
        path: '/admin/support/:id',
        builder: (context, state) {
          final conversationId = int.tryParse(state.pathParameters['id'] ?? '');

          final userId = int.tryParse(
            state.uri.queryParameters['userId'] ?? '',
          );

          if (conversationId == null || userId == null) {
            return Scaffold(
              appBar: AppBar(title: const Text('Support')),
              body: const Center(child: Text('Invalid conversation')),
            );
          }

          return AdminSupportChatScreen(
            conversationId: conversationId,
            userId: userId,
          );
        },
      ),
    ],

    errorBuilder: (context, state) =>
        Scaffold(body: Center(child: Text('Page not found: ${state.uri}'))),
  );
}
