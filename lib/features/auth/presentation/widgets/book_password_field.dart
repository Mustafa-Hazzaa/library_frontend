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
    var score = 0;

    if (password.length >= 8) score++;

    if (RegExp('[a-z]').hasMatch(password) &&
        RegExp('[A-Z]').hasMatch(password)) {
      score++;
    }

    if (RegExp('[0-9]').hasMatch(password)) score++;

    if (RegExp(r'[^A-Za-z0-9]').hasMatch(password)) score++;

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

              final strengthText = switch (score) {
                0 => l10n.authStrength0,
                1 => l10n.authStrength1,
                2 => l10n.authStrength2,
                3 => l10n.authStrength3,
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
