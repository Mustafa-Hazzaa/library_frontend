import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:library_frontend/core/widgets/l10n.dart';
import 'package:library_frontend/features/profile/presentation/providers/profile_notifier.dart';
import 'package:material_ui/material_ui.dart';

class HomeHeader extends ConsumerWidget {
  const HomeHeader({super.key});
 
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileProvider).asData?.value;
    final text = Theme.of(context).textTheme;
    final balance = profile?.balance;
    final firstName = profile?.name.split(' ').first ?? '';
 
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(context.l10n.homeGreeting, style: text.bodyMedium),
              Text(
                firstName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: text.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        if (profile != null && balance != null)
          ActionChip(
            avatar: const Icon(Icons.account_balance_wallet_outlined, size: 18),
            label: Text('${balance.toStringAsFixed(2)} ${profile.currency}'),
            onPressed: () => context.go('/profile'),
          ),
      ],
    );
  }
}
 