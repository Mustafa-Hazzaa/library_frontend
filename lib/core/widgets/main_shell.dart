
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:library_frontend/core/widgets/l10n.dart';
import 'package:library_frontend/features/auth/presentation/providers/auth_notifier.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:liquid_glass_floating_tab_bar/liquid_glass_floating_tab_bar.dart';

import '../../features/notifications/presentation/widgets/notifications_button.dart';


class MainShell extends ConsumerStatefulWidget {
  const MainShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  ConsumerState<MainShell> createState() => _MainShellState();
}

class _MainShellState extends ConsumerState<MainShell> {
  final _navController = LiquidGlassNavBarController();

  LiquidGlassNavStyle _styleFor(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final base = theme.brightness == Brightness.dark
        ? LiquidGlassNavStyle.dark()
        : LiquidGlassNavStyle.light();

    return base.copyWith(
      backgroundColor: cs.surface.withValues(alpha: 0.75),
      borderColor: cs.outlineVariant.withValues(alpha: 0.9),
      indicatorColor: cs.secondaryContainer.withValues(alpha: 0.9),
      dragIndicatorColor: cs.secondaryContainer.withValues(alpha: 0.3),
      lensScale: 1.08,
      lensOverflow: 10,
      lensIconScale: 1.12,

      iconColor: cs.onSurfaceVariant,
      activeIconColor: cs.primary,
      badgeColor: cs.tertiary,
      badgeTextColor: cs.onTertiary,
      showLabels: true,
      labelBehavior: NavLabelBehavior.always,
    );
  }

  @override
  Widget build(BuildContext context) {
    final shell = widget.navigationShell;
    final isAdmin = ref.watch(authProvider).isAdmin;

    final itemCount = isAdmin ? 3 : 4;
    final outOfRange = shell.currentIndex >= itemCount;

    if (outOfRange) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) shell.goBranch(0);
      });
    }
    final currentIndex = outOfRange ? 0 : shell.currentIndex;

    return PopScope(
      canPop: shell.currentIndex == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) shell.goBranch(0);
      },
      child: Scaffold(
        extendBody: true,
        body: NotificationListener<ScrollNotification>(
          onNotification: _navController.handleScrollNotification,
          child: shell,
        ),

               appBar: AppBar(
          title: Text(
            context.l10n.appTitle,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          actions: [
            NotificationsButton(),
            if (isAdmin) ...[
              IconButton(
                icon: const Icon(Icons.forum_outlined),
                onPressed: () => context.push('/admin/support'),
              ),
              IconButton(
                icon: const Icon(Icons.settings_outlined),
                onPressed: () => context.push('/settings'),
              ),
            ] else
              IconButton(
                icon: const Icon(Icons.shopping_cart_outlined),
                onPressed: () => context.push('/cart'),
              ),
          ],
        ),

        bottomNavigationBar: LiquidGlassNavBar(
          controller: _navController,
          currentIndex: shell.currentIndex,
          enableDragToSwitch: true,
          enableHaptics: true,
          style: _styleFor(context),
          onTap: (index) => shell.goBranch(
            index,
            initialLocation: index == shell.currentIndex,
          ),
          onTabChanged: (_) => _navController.expand(),
          items: [
                        LiquidGlassNavItem(
              icon: isAdmin ? CupertinoIcons.chart_bar : CupertinoIcons.house,
              activeIcon: isAdmin
                  ? CupertinoIcons.chart_bar_fill
                  : CupertinoIcons.house_fill,
              label: isAdmin ? context.l10n.dashboardTitle : context.l10n.home,
            ),
            LiquidGlassNavItem(
              icon: CupertinoIcons.book,
              activeIcon: CupertinoIcons.book_fill,
              label: context.l10n.book,
            ),
            LiquidGlassNavItem(
              icon: CupertinoIcons.archivebox,
              label: context.l10n.orders,
            ),
           if (!isAdmin)
              LiquidGlassNavItem(
                icon: CupertinoIcons.person,
                activeIcon: CupertinoIcons.person_fill,
                label: context.l10n.profile,
              ),
          ],
        ),
      ),
    );
  }
}
