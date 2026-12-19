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
import 'package:library_frontend/features/auth/presentation/heroes/quill_hero.dart';
import 'package:library_frontend/core/widgets/l10n.dart';
import 'package:library_frontend/features/auth/presentation/providers/auth_result.dart';
import 'package:library_frontend/features/auth/domain/entities/auth_types.dart' hide AuthErrorCode;
import 'package:library_frontend/l10n/generated/app_localizations.dart';

import '../../../../core/constants/enums.dart';

class NewPasswordPage extends ConsumerStatefulWidget {
  const NewPasswordPage({super.key});

  @override
  ConsumerState<NewPasswordPage> createState() => _NewPasswordPageState();
}

class _NewPasswordPageState extends ConsumerState<NewPasswordPage> {
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  AuthError? _error;

  @override
  void initState() {
    super.initState();
    _password.addListener(() => setState(() {})); // live strength bar
  }

  @override
  void dispose() {
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  /// 0 to 4: length, upper+lower case, a digit, a symbol.
  int get _score {
    final p = _password.text;
    var s = 0;
    if (p.length >= 8) s++;
    if (RegExp('[a-z]').hasMatch(p) && RegExp('[A-Z]').hasMatch(p)) s++;
    if (RegExp('[0-9]').hasMatch(p)) s++;
    if (RegExp(r'[^A-Za-z0-9]').hasMatch(p)) s++;
    return s;
  }

  String _scoreText(AppLocalizations l10n) => switch (_score) {
        0 => l10n.authStrength0,
        1 => l10n.authStrength1,
        2 => l10n.authStrength2,
        3 => l10n.authStrength3,
        _ => l10n.authStrength4,
      };

  Future<void> _save() async {
    if (_password.text != _confirm.text) {
      setState(() => _error = "passwordMismatch" as AuthError);
        //  AuthError.code(AuthErrorCode.passwordMismatch));
      return;
    }
    final error = await ref
        .read(authControllerProvider.notifier)
        .setNewPassword(_password.text);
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
    final nav = BookScope.of(context);
    final l10n = context.l10n;

    return BookPaperPage(
      hero: BookHeroFrame(
        designHeight: 290,
        tag: l10n.authNewChapterTag,
        onBack: () => nav.goTo(BookPage.code),
        child: const QuillHero(),
      ),
      children: [
        Text(l10n.authNewPassTitle, style: BookText.serif()),
        const SizedBox(height: 6),
        Text(l10n.authNewPassSub,
            style: BookText.sans(height: 1.4)),
        const SizedBox(height: 20),
        BookTextField(
          label: l10n.authNewPasswordLabel,
          hint: l10n.authPasswordHint8,
          icon: Icons.lock_outline,
          controller: _password,
          obscure: true,
          textInputAction: TextInputAction.next,
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            for (var i = 0; i < 4; i++) ...[
              Expanded(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  height: 6,
                  decoration: BoxDecoration(
                    color: i < _score ? BookColors.teal : BookColors.border,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
              if (i < 3) const SizedBox(width: 6),
            ],
          ],
        ),
        const SizedBox(height: 6),
        Text(_scoreText(l10n), style: BookText.sans(size: 12)),
        const SizedBox(height: 14),
        BookTextField(
          label: l10n.authConfirmLabel,
          hint: l10n.authConfirmHint,
          icon: Icons.lock_outline,
          controller: _confirm,
          obscure: true,
        ),
        const SizedBox(height: 14),
        if (_error != null) ...[
          Text(_error!.resolve(l10n),
              style: BookText.sans(size: 13, color: BookColors.terracotta)),
          const SizedBox(height: 10),
        ],
        BookButton(label: l10n.authSavePassword, loading: busy, onPressed: _save),
      ],
    );
  }
}
