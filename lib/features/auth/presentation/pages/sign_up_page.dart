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
import 'package:library_frontend/features/auth/presentation/heroes/cards_hero.dart';
import 'package:library_frontend/core/widgets/l10n.dart';
import 'package:library_frontend/features/auth/presentation/providers/auth_result.dart';

import '../../../../core/constants/enums.dart';

class SignUpPage extends ConsumerStatefulWidget {
  const SignUpPage({super.key});

  @override
  ConsumerState<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends ConsumerState<SignUpPage> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  MemberType _type = MemberType.student;
  AuthError? _error;

  @override
  void initState() {
    super.initState();
    // Redraw the card while the person types their name.
    _name.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _done(Future<AuthError?> job) async {
    final error = await job;
    if (!mounted) return;
    if (error != null) {
      setState(() => _error = error);
      return;
    }
    setState(() => _error = null);
    BookScope.of(context).goTo(BookPage.done);
  }

  @override
  Widget build(BuildContext context) {
    final busy = ref.watch(authControllerProvider);
    final auth = ref.read(authControllerProvider.notifier);
    final nav = BookScope.of(context);
    final l10n = context.l10n;

    return BookPaperPage(
      hero: BookHeroFrame(
        designHeight: 210,
        onBack: () => nav.goTo(BookPage.login),
        child: CardsHero(name: _name.text),
      ),
      children: [
        Text(l10n.authGetCardTitle, style: BookText.serif()),
        const SizedBox(height: 20),
        BookTextField(
          label: l10n.authFullNameLabel,
          hint: l10n.authFullNameHint,
          icon: Icons.person_outline,
          controller: _name,
          textInputAction: TextInputAction.next,
        ),
        const SizedBox(height: 14),
        BookTextField(
          label: l10n.authEmailLabel,
          hint: 'you@example.com',
          icon: Icons.mail_outline,
          controller: _email,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
        ),
        const SizedBox(height: 14),
        BookTextField(
          label: l10n.authPasswordLabel,
          hint: l10n.authPasswordHint8,
          icon: Icons.lock_outline,
          controller: _password,
          obscure: true,
        ),
        const SizedBox(height: 14),
        Text(l10n.authJoiningAs,
            style: BookText.sans(
                size: 13,
                color: const Color(0xFF3F362B),
                weight: FontWeight.w500)),
        const SizedBox(height: 6),
        Row(
          children: [
            for (final t in MemberType.values) ...[
              Expanded(
                child: _TypeChoice(
                  label: switch (t) {
                    MemberType.student => l10n.authMemberStudent,
                    MemberType.admin => l10n.authMemberStaff,
                  },
                  selected: _type == t,
                  onTap: () => setState(() => _type = t),
                ),
              ),
              if (t != MemberType.values.last) const SizedBox(width: 8),
            ],
          ],
        ),
        const SizedBox(height: 14),
        if (_error != null) ...[
          Text(_error!.resolve(l10n),
              style: BookText.sans(size: 13, color: BookColors.terracotta)),
          const SizedBox(height: 10),
        ],
        BookButton(
          label: l10n.authGetCardButton,
          loading: busy,
          onPressed: () => _done(auth.register(
            name: _name.text.trim(),
            email: _email.text.trim(),
            password: _password.text,
            type: _type,
          )),
        ),
        const SizedBox(height: 14),
        BookOrDivider(l10n.authOrSignUpWith),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: BookSocialButton(
                icon: const Icon(Icons.g_mobiledata, size: 30),
                label: 'Google',
                onPressed: busy
                    ? null
                    : () =>
                        _done(auth
                            .signInWithProvider(SocialProvider.google)
                            .then((r) => r.error)),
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
                        _done(auth
                            .signInWithProvider(SocialProvider.apple)
                            .then((r) => r.error)),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(l10n.authAlreadyMember, style: BookText.sans(size: 14)),
            TextButton(
              onPressed: () => nav.goTo(BookPage.login),
              child: Text(l10n.authLogIn,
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

class _TypeChoice extends StatelessWidget {
  const _TypeChoice(
      {required this.label, required this.selected, required this.onTap});
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 44,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? BookColors.ink : BookColors.paperLight,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
                color: selected ? BookColors.ink : BookColors.border, width: 1.5),
          ),
          child: Text(label,
              style: BookText.sans(
                  size: 14,
                  color: selected ? BookColors.paper : BookColors.ink,
                  weight: FontWeight.w500)),
        ),
      ),
    );
  }
}
