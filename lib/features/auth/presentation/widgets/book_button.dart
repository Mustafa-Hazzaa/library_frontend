import 'package:material_ui/material_ui.dart';

import 'package:library_frontend/features/auth/presentation/theme/book_theme.dart';

class BookButton extends StatelessWidget {
  const BookButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.loading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 54,
      child: FilledButton(
        onPressed: loading ? null : onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: BookColors.terracotta,
          disabledBackgroundColor: BookColors.terracotta.withValues(alpha: 0.6),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: BookText.sans(
              size: 16, color: Colors.white, weight: FontWeight.w600),
        ),
        child: loading
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                    strokeWidth: 2.5, color: Colors.white),
              )
            : Text(label, style: const TextStyle(color: Colors.white)),
      ),
    );
  }
}
