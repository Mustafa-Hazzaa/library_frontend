import 'package:material_ui/material_ui.dart';

import 'package:library_frontend/core/validation/app_validators.dart';
import 'package:library_frontend/core/widgets/l10n.dart';
import 'package:library_frontend/features/auth/presentation/theme/book_theme.dart';
import 'package:library_frontend/features/auth/presentation/widgets/book_text_field.dart';

class BookPasswordField extends StatelessWidget {
  const BookPasswordField({
    super.key,
    required this.name,
    required this.controller,
    this.label,
    this.hint,
    this.textInputAction,
    this.showStrength = false,
    this.isNewPassword = true,
  });

  final String name;
  final TextEditingController controller;
  final String? label;
  final String? hint;
  final TextInputAction? textInputAction;
  final bool showStrength;
  final bool isNewPassword;

  int _getScore(String password) {
    if (password.isEmpty) return 0;

    var score = 0;

    if (password.length >= 8) score++;

    if (RegExp('[a-z]').hasMatch(password) &&
        RegExp('[A-Z]').hasMatch(password)) {
      score++;
    }

    if (RegExp('[0-9]').hasMatch(password)) score++;

    // Same symbol rule as AppValidators.password.
    if (RegExp(r'[^\w\s]').hasMatch(password)) score++;

    // Too short to be accepted, so never rate it above level 2.
    if (password.length < 8) return score.clamp(1, 2);

    // At 8+ the length point is already counted, so score is at least 1.
    return score;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BookTextField(
          name: name,
          label: label ?? l10n.authNewPasswordLabel,
          hint: hint ?? l10n.authPasswordHint8,
          icon: Icons.lock_outline,
          controller: controller,
          obscure: true,
          textInputAction: textInputAction,
          validator: AppValidators.password(context),
          autofillHints: [
            isNewPassword ? AutofillHints.newPassword : AutofillHints.password,
          ],
        ),

        if (showStrength)
          ValueListenableBuilder<TextEditingValue>(
            valueListenable: controller,
            builder: (context, value, child) {
              final score = _getScore(value.text);

              // The hint names the first rule still missing.
              final password = value.text;
              final strengthText = switch (password) {
                '' => l10n.authStrength0,
                _ when !RegExp('[a-z]').hasMatch(password) =>
                  l10n.authNeedLowercase,
                _ when !RegExp('[A-Z]').hasMatch(password) =>
                  l10n.authNeedUppercase,
                _ when !RegExp('[0-9]').hasMatch(password) =>
                  l10n.authNeedNumber,
                _ when !RegExp(r'[^\w\s]').hasMatch(password) =>
                  l10n.authNeedSymbol,
                _ when password.length < 8 => l10n.authNeedLength,
                _ => l10n.authStrength4,
              };

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      for (var i = 0; i < 4; i++) ...[
                        Expanded(
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 250),
                            height: 6,
                            decoration: BoxDecoration(
                              color: i < score
                                  ? BookColors.teal
                                  : BookColors.border,
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                        ),
                        if (i < 3) const SizedBox(width: 6),
                      ],
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(strengthText, style: BookText.sans(size: 12)),
                ],
              );
            },
          ),
      ],
    );
  }
}