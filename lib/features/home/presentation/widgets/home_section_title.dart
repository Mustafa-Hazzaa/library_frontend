import 'package:library_frontend/core/widgets/l10n.dart';
import 'package:material_ui/material_ui.dart';

class HomeSectionTitle extends StatelessWidget {
  const HomeSectionTitle({super.key, required this.title, this.onSeeAll});
 
  final String title;
  final VoidCallback? onSeeAll;
 
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
        ),
        if (onSeeAll != null)
          TextButton(
            onPressed: onSeeAll,
            child: Text(context.l10n.homeSeeAll),
          ),
      ],
    );
  }
}
 