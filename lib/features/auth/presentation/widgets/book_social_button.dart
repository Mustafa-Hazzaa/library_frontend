import 'package:material_ui/material_ui.dart';

import 'package:library_frontend/features/auth/presentation/theme/book_theme.dart';

class BookSocialButton extends StatelessWidget {
  const BookSocialButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final Widget icon;
  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: BookColors.paperLight,
          foregroundColor: BookColors.ink,
          padding: const EdgeInsets.symmetric(horizontal: 6),
          side: const BorderSide(color: BookColors.border, width: 1.5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            icon,
            const SizedBox(width: 4),
            Text(label,
                style: BookText.sans(
                    size: 14, color: BookColors.ink, weight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}
