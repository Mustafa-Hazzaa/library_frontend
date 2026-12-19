import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:library_frontend/features/auth/presentation/theme/book_theme.dart';
import 'package:library_frontend/features/auth/presentation/widgets/book_hero_frame.dart';
import 'package:library_frontend/features/auth/presentation/widgets/book_text_field.dart';
import 'package:library_frontend/features/auth/presentation/widgets/book_paper_page.dart';
import 'package:library_frontend/features/auth/presentation/widgets/book_button.dart';
import 'package:library_frontend/features/auth/presentation/providers/auth_controller.dart';
import 'package:library_frontend/features/auth/presentation/book/book_page.dart';
import 'package:library_frontend/features/auth/presentation/book/book_scope.dart';
import 'package:library_frontend/features/auth/presentation/book/page_feedback.dart';
import 'package:library_frontend/features/auth/presentation/heroes/plane_hero.dart';
import 'package:library_frontend/core/widgets/l10n.dart';
import 'package:library_frontend/features/auth/presentation/providers/auth_result.dart';

import '../../../../core/constants/enums.dart' show BookPage;

class ForgotPage extends ConsumerStatefulWidget {
  const ForgotPage({super.key});

  @override
  ConsumerState<ForgotPage> createState() => _ForgotPageState();
}

class _ForgotPageState extends ConsumerState<ForgotPage>
    with TickerProviderStateMixin {
  final _email = TextEditingController();
  AuthError? _error;

  late final AnimationController _flight = AnimationController(
      vsync: this, duration: const Duration(seconds: 5))
    ..repeat(reverse: true);
  late final AnimationController _loop = AnimationController(
      vsync: this, duration: const Duration(seconds: 1));
  late final AnimationController _away = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 650));

  @override
  void dispose() {
    _email.dispose();
    _flight.dispose();
    _loop.dispose();
    _away.dispose();
    super.dispose();
  }

  void _tossPlane() {
    if (_loop.isAnimating || _away.isAnimating) return;
    PageFeedback.tick();
    _loop.forward(from: 0);
  }

  Future<void> _send() async {
    final error = await ref
        .read(authControllerProvider.notifier)
        .sendResetLink(_email.text.trim());
    if (!mounted) return;
    if (error != null) {
      setState(() => _error = error);
      return;
    }
    setState(() => _error = null);
    await _away.forward(); // the plane flies off with the message
    if (!mounted) return;
    BookScope.of(context).goTo(BookPage.code);
    Future<void>.delayed(const Duration(milliseconds: 1400), () {
      if (mounted) _away.reset(); // bring the plane back for next time
    });
  }

  @override
  Widget build(BuildContext context) {
    final busy = ref.watch(authControllerProvider);
    final nav = BookScope.of(context);
    final l10n = context.l10n;

    return BookPaperPage(
      hero: BookHeroFrame(
        designHeight: 290,
        tag: l10n.authTapPlane,
        onBack: () => nav.goTo(BookPage.login),
        child: PlaneHero(
          flight: _flight,
          loop: _loop,
          away: _away,
          onTapPlane: _tossPlane,
        ),
      ),
      children: [
        Text(l10n.authForgotTitle, style: BookText.serif()),
        const SizedBox(height: 6),
        Text(l10n.authForgotSub,
            style: BookText.sans(height: 1.4)),
        const SizedBox(height: 20),
        BookTextField(
          label: l10n.authEmailLabel,
          hint: 'you@example.com',
          icon: Icons.mail_outline,
          controller: _email,
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 14),
        if (_error != null) ...[
          Text(_error!.resolve(l10n),
              style: BookText.sans(size: 13, color: BookColors.terracotta)),
          const SizedBox(height: 10),
        ],
        BookButton(label: l10n.authSendReset, loading: busy, onPressed: _send),
        const SizedBox(height: 14),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(l10n.authRememberedIt, style: BookText.sans(size: 14)),
            TextButton(
              onPressed: () => nav.goTo(BookPage.login),
              child: Text(l10n.authBackToLogin,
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
