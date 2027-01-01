import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:library_frontend/core/providers/theme_provider.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../../core/widgets/l10n.dart';
import '../../../auth/presentation/providers/auth_notifier.dart';
import '../../domain/entities/profile.dart';
import '../providers/profile_notifier.dart';
import '../widgets/profile_avatar.dart';
import '../widgets/profile_info_card.dart';
import '../widgets/profile_menu_tile.dart';
import 'avatar_screen.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(profileProvider);
    final isAdmin = ref.watch(authProvider).isAdmin;

    return profileAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.cloud_off_rounded, size: 40),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () => ref.invalidate(profileProvider),
              child: Text(context.l10n.retry),
            ),
          ],
        ),
      ),
      data: (profile) => _ProfileContent(profile: profile, isAdmin: isAdmin),
    );
  }
}

class _ProfileContent extends ConsumerWidget {
  const _ProfileContent({required this.profile, required this.isAdmin});

  final Profile profile;
  final bool isAdmin;

 @override
Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final bottomInset = MediaQuery.paddingOf(context).bottom + 110;

    final divider = Divider(
      height: 1,
      color: scheme.outlineVariant.withValues(alpha: 0.6),
    );

    final tiles = <Widget>[
     
      ProfileMenuTile(
        icon: Icons.settings_outlined,
        iconBackground: scheme.secondaryContainer,
        iconColor: scheme.onSecondaryContainer,
        title: context.l10n.settingsTitle,
        onTap: () => context.push('/settings'),
      ),

      ProfileMenuTile(
        icon: Icons.dark_mode_outlined,
        iconBackground: scheme.secondaryContainer,
        iconColor: scheme.onSecondaryContainer,
        title: 'Dark Mode',
        trailing: Switch.adaptive(
          value: ref.watch(themeModeProvider) == ThemeMode.dark,
          onChanged: (enabled) {
            ref.read(themeModeProvider.notifier).state =
                enabled ? ThemeMode.dark : ThemeMode.light;
          },
        ),
      ),


      if (!isAdmin) ...[
        ProfileMenuTile(
          icon: Icons.account_balance_wallet_outlined,
          iconBackground: scheme.secondary,
          iconColor: scheme.onSecondary,
          title: context.l10n.lubabPayBalance,
          trailing: Text(
            profile.balance == null
                ? '—'
                : '${profile.balance!.toStringAsFixed(2)} ${profile.currency}',
            style: theme.textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w600,
              color: scheme.primary,
            ),
          ),
        ),
        ProfileMenuTile(
          icon: Icons.headset_mic_rounded,
          iconBackground: scheme.primaryContainer,
          iconColor: scheme.onPrimaryContainer,
          title: 'Support',
          onTap: () => context.push('/support'),
        ),
      ],

      if (isAdmin)
        ProfileMenuTile(
          icon: Icons.forum_rounded,
          iconBackground: scheme.primaryContainer,
          iconColor: scheme.onPrimaryContainer,
          title: 'Support Conversations',
          onTap: () => context.push('/admin/support'),
        ),
    ];

    return ListView(
      padding: EdgeInsets.fromLTRB(16, 8, 16, bottomInset),
      children: [
        Center(
          child: ProfileAvatar(
            avatarIndex: profile.avatarIndex,
            onEdit: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const AvatarScreen()),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        Text(
          profile.name,
          textAlign: TextAlign.center,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          profile.email,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: scheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 20),

        ProfileInfoCard(profile: profile),
        const SizedBox(height: 12),

        Material(
          color: scheme.surface,
          borderRadius: BorderRadius.circular(24),
          clipBehavior: Clip.antiAlias,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Column(
              children: [
                for (var i = 0; i < tiles.length; i++) ...[
                  if (i > 0) divider,
                  tiles[i],
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}