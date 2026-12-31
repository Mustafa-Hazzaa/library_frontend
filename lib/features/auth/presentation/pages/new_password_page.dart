import '../../../../core/errors/app_error.dart';
import '../../../../core/errors/error_code.dart';
import 'package:flutter/services.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:library_frontend/features/auth/presentation/theme/book_theme.dart';
import 'package:library_frontend/features/auth/presentation/widgets/book_hero_frame.dart';
import 'package:library_frontend/features/auth/presentation/widgets/book_password_field.dart';
import 'package:library_frontend/features/auth/presentation/widgets/book_paper_page.dart';
import 'package:library_frontend/features/auth/presentation/widgets/book_button.dart';
import 'package:library_frontend/features/auth/presentation/providers/auth_controller.dart';
import 'package:library_frontend/features/auth/presentation/book/book_scope.dart';
import 'package:library_frontend/features/auth/presentation/heroes/quill_hero.dart';
import 'package:library_frontend/core/widgets/l10n.dart';

import '../../../../core/constants/enums.dart';

class NewPasswordPage extends ConsumerStatefulWidget {
  const NewPasswordPage({super.key});

  @override
  ConsumerState<NewPasswordPage> createState() => _NewPasswordPageState();
}

class _NewPasswordPageState extends ConsumerState<NewPasswordPage> {
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  final _formKey = GlobalKey<FormBuilderState>();

  // Keyboard navigation
  final _confirmFocus = FocusNode();

  AppError? _error;
  BookNavigator? _nav;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final nav = BookScope.of(context);

    if (!identical(_nav, nav)) {
      _nav?.formReset.removeListener(_resetForm);
      _nav = nav;
      nav.formReset.addListener(_resetForm);
    }
  }

  @override
  void dispose() {
    _nav?.formReset.removeListener(_resetForm);

    _password.dispose();
    _confirm.dispose();
    _confirmFocus.dispose();

    super.dispose();
  }

  void _resetForm() {
    _password.clear();
    _confirm.clear();

    setState(() {
      _error = null;
    });
  }

  Future<void> _save() async {
    if (ref.read(authControllerProvider)) return;

    FocusScope.of(context).unfocus();

    setState(() => _error = null);

    // Validate both password fields first.
    if (!(_formKey.currentState?.saveAndValidate() ?? false)) {
      return;
    }

    if (_password.text != _confirm.text) {
      setState(() {
        _error = const AppError.code(ErrorCode.passwordMismatch);
      });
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

    TextInput.finishAutofillContext();
    BookScope.of(context).goTo(BookPage.done);
  }

  @override
  Widget build(BuildContext context) {
    final busy = ref.watch(authControllerProvider);
    final nav = BookScope.of(context);
    final l10n = context.l10n;

    return AutofillGroup(
      child: FormBuilder(
        key: _formKey,
        child: BookPaperPage(
          hero: BookHeroFrame(
            onBack: () => nav.goTo(BookPage.login),
            designHeight: 290,
            child: const QuillHero(),
          ),
          children: [
            Text(l10n.authNewPassTitle, style: BookText.serif()),
            const SizedBox(height: 6),
            Text(l10n.authNewPassSub, style: BookText.sans(height: 1.4)),
            const SizedBox(height: 20),

            // New password → Confirm password
            BookPasswordField(
              name: 'new_password',
              label: l10n.authNewPasswordLabel,
              hint: l10n.authPasswordHint8,
              controller: _password,
              textInputAction: TextInputAction.next,
              showStrength: true,
              onSubmitted: (_) => _confirmFocus.requestFocus(),
            ),

            const SizedBox(height: 14),

            // Confirm password → Save
            BookPasswordField(
              name: 'confirm_password',
              label: l10n.authConfirmLabel,
              hint: l10n.authConfirmHint,
              controller: _confirm,
              textInputAction: TextInputAction.done,
              isNewPassword: true,
              focusNode: _confirmFocus,
              onSubmitted: (_) => _save(),
            ),

            const SizedBox(height: 14),

            if (_error != null) ...[
              Text(
                _error!.resolve(l10n),
                style: BookText.sans(
                  size: 13,
                  color: BookColors.terracotta,
                ),
              ),
              const SizedBox(height: 10),
            ],

            BookButton(
              label: l10n.authSavePassword,
              loading: busy,
              onPressed: _save,
            ),
          ],
        ),
      ),
    );
  }
}