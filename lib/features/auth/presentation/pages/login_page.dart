import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:library_frontend/features/auth/presentation/theme/book_theme.dart';
import 'package:library_frontend/features/auth/presentation/widgets/book_hero_frame.dart';
import 'package:library_frontend/features/auth/presentation/widgets/book_text_field.dart';
import 'package:library_frontend/features/auth/presentation/widgets/book_or_divider.dart';
import 'package:library_frontend/features/auth/presentation/widgets/book_paper_page.dart';
import 'package:library_frontend/features/auth/presentation/widgets/book_button.dart';
import 'package:library_frontend/features/auth/presentation/widgets/book_social_button.dart';
import 'package:library_frontend/features/auth/domain/entities/auth_types.dart';
import 'package:library_frontend/features/auth/presentation/providers/auth_controller.dart';
import 'package:library_frontend/features/auth/presentation/book/book_page.dart';
import 'package:library_frontend/features/auth/presentation/book/book_scope.dart';
import 'package:library_frontend/features/auth/presentation/heroes/shelf_hero.dart';
import 'package:library_frontend/core/widgets/l10n.dart';
import 'package:library_frontend/features/auth/presentation/providers/auth_result.dart';

import '../../../../core/constants/enums.dart' show BookPage;

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _id = TextEditingController();
  final _password = TextEditingController();
  final _spineKey = GlobalKey(); // lets us find the book that will drop
  bool _spineHidden = false;
  AuthError? _error;

  @override
  void dispose() {
    _id.dispose();
    _password.dispose();
    super.dispose();
  }

  /// Screen position of the book on the shelf.
  Rect _spineRect() {
    final box = _spineKey.currentContext!.findRenderObject()! as RenderBox;
    final topLeft = box.localToGlobal(Offset.zero);
    final bottomRight = box.localToGlobal(box.size.bottomRight(Offset.zero));
    return Rect.fromPoints(topLeft, bottomRight);
  }

  /// Runs a login job; on success the book leaves the shelf.
  Future<void> _finish(Future<AuthResult> job) async {
    final result = await job;
    if (!mounted) return;
    final session = result.session;
    if (result.error != null || session == null) {
      setState(() => _error = result.error);
      return;
    }
    setState(() {
      _error = null;
      _spineHidden = true; // the shelf now has a gap
    });
    // The book animation (BookEnterOverlay) opens the session when it ends.
    await BookScope.of(context).enterApp(_spineRect(), session);
  }

  @override
  Widget build(BuildContext context) {
    final busy = ref.watch(authControllerProvider);
    final auth = ref.read(authControllerProvider.notifier);
    final nav = BookScope.of(context);
    final l10n = context.l10n;

    return BookPaperPage(
      hero: BookHeroFrame(
        designHeight: 230,
        child: ShelfHero(spineKey: _spineKey, hideSpine: _spineHidden),
      ),
      children: [
        Text(l10n.authWelcomeBack, style: BookText.serif()),
        const SizedBox(height: 4),
        Text(l10n.authWelcomeBackSub, style: BookText.sans()),
        const SizedBox(height: 20),
        BookTextField(
          label: l10n.authIdLabel,
          hint: 'LIB-0000-0000',
          icon: Icons.mail_outline,
          controller: _id,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
        ),
        const SizedBox(height: 14),
        BookTextField(
          label: l10n.authPasswordLabel,
          hint: l10n.authPasswordHint,
          icon: Icons.lock_outline,
          controller: _password,
          obscure: true,
          textInputAction: TextInputAction.done,
        ),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () => nav.goTo(BookPage.forgot),
            child: Text(l10n.authForgotPassword,
                style: BookText.sans(
                    size: 14,
                    color: BookColors.terracotta,
                    weight: FontWeight.w600)),
          ),
        ),
        if (_error != null) ...[
          Text(_error!.resolve(l10n),
              style: BookText.sans(size: 13, color: BookColors.terracotta)),
          const SizedBox(height: 10),
        ],
        BookButton(
          label: l10n.authOpenShelf,
          loading: busy,
          onPressed: () => _finish(
              auth.signIn(id: _id.text.trim(), password: _password.text)),
        ),
        const SizedBox(height: 14),
        BookOrDivider(l10n.authOrContinueWith),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: BookSocialButton(
                icon: const Icon(Icons.g_mobiledata, size: 30),
                label: 'Google',
                onPressed: busy
                    ? null
                    : () => _finish(
                        auth.signInWithProvider(SocialProvider.google)),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: BookSocialButton(
                icon: const Icon(Icons.apple, size: 22),
                label: 'Apple',
                onPressed: busy
                    ? null
                    : () =>
                        _finish(auth.signInWithProvider(SocialProvider.apple)),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: BookSocialButton(
                icon: const Icon(Icons.qr_code_scanner, size: 20),
                label: l10n.authCardScan,
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(l10n.authScannerSoon)),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(l10n.authNewHere, style: BookText.sans(size: 14)),
            TextButton(
              onPressed: () => nav.goTo(BookPage.signUp),
              child: Text(l10n.authCreateAccount,
                  style: BookText.sans(
                      size: 14,
                      color: BookColors.terracotta,
                      weight: FontWeight.w600)),
            ),
          ],
        ),
      ],
    );
  }
}
