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
    final error =
        await ref.read(authControllerProvider.notifier).verifyCode(_code);
    if (!mounted) return;
    if (error != null) {
      setState(() => _error = error);
      return;
    }
    setState(() => _error = null);
    BookScope.of(context).goTo(BookPage.newPassword);
  }

  @override
  Widget build(BuildContext context) {
    final busy = ref.watch(authControllerProvider);
    final nav = BookScope.of(context);
    final l10n = context.l10n;

    return BookPaperPage(
      hero: BookHeroFrame(
        designHeight: 290,
        tag: l10n.authTapMailbox,
        onBack: () => nav.goTo(BookPage.forgot),
        child: const MailboxHero(),
      ),
      children: [
        Text(l10n.authCodeTitle, style: BookText.serif()),
        const SizedBox(height: 6),
        Text(l10n.authCodeSub,
            style: BookText.sans(height: 1.4)),
        const SizedBox(height: 20),
        Directionality(
          textDirection: TextDirection.ltr, // digits always run left to right
          child: CodeBoxes(onChanged: (value) => _code = value),
        ),
        const SizedBox(height: 14),
        if (_error != null) ...[
          Text(_error!.resolve(l10n),
              style: BookText.sans(size: 13, color: BookColors.terracotta)),
          const SizedBox(height: 10),
        ],
        BookButton(label: l10n.authVerify, loading: busy, onPressed: _verify),
        const SizedBox(height: 14),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(l10n.authDidntGet, style: BookText.sans(size: 14)),
            TextButton(
              onPressed: () => nav.goTo(BookPage.forgot),
              child: Text(l10n.authResend,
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
