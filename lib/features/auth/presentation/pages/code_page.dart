import 'package:library_frontend/features/auth/presentation/providers/auth_notifier.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:library_frontend/features/auth/presentation/theme/book_theme.dart';
import 'package:library_frontend/features/auth/presentation/widgets/book_hero_frame.dart';
import 'package:library_frontend/features/auth/presentation/widgets/book_paper_page.dart';
import 'package:library_frontend/features/auth/presentation/widgets/book_button.dart';
import 'package:library_frontend/features/auth/presentation/providers/auth_controller.dart';
import 'package:library_frontend/features/auth/presentation/book/book_scope.dart';
import 'package:library_frontend/features/auth/presentation/heroes/mailbox_hero.dart';
import 'package:library_frontend/features/auth/presentation/widgets/code_boxes.dart';
import 'package:library_frontend/core/widgets/l10n.dart';
import 'package:library_frontend/features/auth/presentation/providers/auth_result.dart';

import '../../../../core/constants/enums.dart';

class CodePage extends ConsumerStatefulWidget {
  const CodePage({super.key});
  @override
  ConsumerState<CodePage> createState() => _CodePageState();
}

class _CodePageState extends ConsumerState<CodePage> {
  String _code = '';
  AuthError? _error;

  Future<void> _verify() async {
    final error = await ref
        .read(authControllerProvider.notifier)
        .verifyCode(_code);

    if (!mounted) return;

    if (error != null) {
      setState(() => _error = error);
      return;
    }

    setState(() => _error = null);
    if (ref.read(authControllerProvider.notifier).isResetting) {
      BookScope.of(context).goTo(BookPage.newPassword);
    }
    BookScope.of(context).goTo(BookPage.newPassword);
  }

  @override
  Widget build(BuildContext context) {
    final busy = ref.watch(authControllerProvider);
    final user = ref.watch(authProvider.select((state) => state.user));
    final nav = BookScope.of(context);

    return BookPaperPage(
      hero: BookHeroFrame(
        designHeight: 290,
        tag: context.l10n.authTapMailbox,
        child: const MailboxHero(),
      ),
      children: [
        Text(context.l10n.authCodeTitle, style: BookText.serif()),
        const SizedBox(height: 6),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: context.l10n.authCodeSubPrefix,
                style: BookText.sans(height: 1.4),
              ),
              TextSpan(
                text: user?.phoneNumber ?? "",
                style: BookText.sans(
                  height: 1.4,
                  color: BookColors.terracotta,
                  weight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Center(
          child: TextButton.icon(
            onPressed: () => nav.goTo(BookPage.signUp),
            icon: const Icon(Icons.arrow_back),
            label: Text(
              context.l10n.authBackToRegister,
              style: BookText.sans(
                size: 14,
                color: BookColors.terracotta,
                weight: FontWeight.w600,
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        Directionality(
          textDirection: TextDirection.ltr, // digits always run left to right
          child: CodeBoxes(onChanged: (value) => _code = value),
        ),
        const SizedBox(height: 14),
        if (_error != null) ...[
          Text(
            _error!.resolve(context.l10n),
            style: BookText.sans(size: 13, color: BookColors.terracotta),
          ),
          const SizedBox(height: 10),
        ],
        BookButton(
          label: context.l10n.authVerify,
          loading: busy,
          onPressed: _verify,
        ),
        const SizedBox(height: 14),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(context.l10n.authDidntGet, style: BookText.sans(size: 14)),
            TextButton(
              onPressed: () => nav.goTo(BookPage.forgot),
              child: Text(
                context.l10n.authResend,
                style: BookText.sans(
                  size: 14,
                  color: BookColors.terracotta,
                  weight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
