import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:library_frontend/features/auth/domain/entities/auth_session.dart';
import 'package:library_frontend/features/auth/presentation/book/book_stack.dart';
import 'package:library_frontend/features/auth/presentation/pages/code_page.dart';
import 'package:library_frontend/features/auth/presentation/pages/cover_page.dart';
import 'package:library_frontend/features/auth/presentation/pages/done_page.dart';
import 'package:library_frontend/features/auth/presentation/pages/forgot_page.dart';
import 'package:library_frontend/features/auth/presentation/pages/login_page.dart';
import 'package:library_frontend/features/auth/presentation/pages/new_password_page.dart';
import 'package:library_frontend/features/auth/presentation/pages/sign_up_page.dart';
import 'package:library_frontend/features/auth/presentation/providers/book_entry_provider.dart';
import 'package:library_frontend/features/auth/presentation/theme/book_theme.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/enums.dart';

/// The whole authentication flow, shown as ONE book.
/// Routes: /login (cover), /register (opens on sign up),
/// /forgot-password (opens on forgot password).
class AuthBookScreen extends ConsumerWidget {
  const AuthBookScreen({super.key, this.initialPage = BookPage.cover});

  final BookPage initialPage;

  Widget _page(BookPage page) => switch (page) {
        BookPage.cover => const CoverPage(),
        BookPage.login => const LoginPage(),
        BookPage.signUp => const SignUpPage(),
        BookPage.forgot => const ForgotPage(),
        BookPage.code => const CodePage(),
        BookPage.newPassword => const NewPasswordPage(),
        BookPage.done => const DonePage(),
      };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: BookColors.ink,
        body: BookStack(
          initialPage: initialPage,
          pageBuilder: _page,
          // The animation itself lives in BookEnterOverlay (above the router).
          onEnterApp: (Rect spine, AuthSession session) async {
            ref.read(bookEntryProvider.notifier).start(spine, session);
          },
        ),
      ),
    );
  }
}
