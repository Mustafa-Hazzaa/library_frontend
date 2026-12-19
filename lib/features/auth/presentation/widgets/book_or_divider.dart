import 'package:material_ui/material_ui.dart';

import 'package:library_frontend/features/auth/presentation/theme/book_theme.dart';

class BookOrDivider extends StatelessWidget {
  const BookOrDivider(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) {
    const line = Expanded(child: Divider(color: BookColors.border, height: 1));
    return Row(children: [
      line,
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Text(text, style: BookText.sans(size: 13)),
      ),
      line,
    ]);
  }
}
