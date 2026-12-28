import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:library_frontend/core/widgets/l10n.dart';
import 'package:library_frontend/features/home/presentation/providers/home_provider.dart';
import 'package:material_ui/material_ui.dart';

class ReturnSoonCard extends ConsumerWidget {
  const ReturnSoonCard({super.key});
 
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reminder = ref.watch(returnReminderProvider).asData?.value;
    if (reminder == null) return const SizedBox.shrink();
 
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
 
    final status = reminder.isOverdue
        ? l10n.homeOverdueBy(-reminder.daysLeft)
        : l10n.homeDaysLeft(reminder.daysLeft);
 
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Material(
        color: colors.tertiary,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () => context.go('/orders'),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  reminder.isOverdue ? l10n.homeReturnOverdue : l10n.homeReturnSoon,
                  style: text.labelMedium?.copyWith(color: colors.onTertiary),
                ),
                const SizedBox(height: 4),
                Text(
                  reminder.bookTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: text.titleMedium?.copyWith(
                    color: colors.onTertiary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  status,
                  style: text.bodyMedium?.copyWith(color: colors.onTertiary),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
 