import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:liquid_glass_floating_tab_bar/liquid_glass_floating_tab_bar.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  // one controller listens to scrolling in every tab
  final _navController = LiquidGlassNavBarController();


  /// Builds the bar style from the app theme (light and dark automatically).
  LiquidGlassNavStyle _styleFor(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final base = theme.brightness == Brightness.dark
        ? LiquidGlassNavStyle.dark()
        : LiquidGlassNavStyle.light();

    final isAndroid = defaultTargetPlatform == TargetPlatform.android;

    return base.copyWith(
      // a lighter blur keeps lower-end Android phones smooth
      blurSigma: isAndroid ? 14 : 20,
      backgroundColor: cs.surface.withValues(alpha: 0.65),
      borderColor: cs.outlineVariant.withValues(alpha: 0.6),
      indicatorColor: cs.secondaryContainer.withValues(alpha: 0.9),
      dragIndicatorColor: cs.secondaryContainer.withValues(alpha: 0.5),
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

    return PopScope(
      // Android back button: from Search/Profile go to Home first,
      // and only exit the app from Home
      canPop: shell.currentIndex == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) shell.goBranch(0);
      },
      child: Scaffold(
        extendBody: true, // content scrolls behind the glass
        body: NotificationListener<ScrollNotification>(
          onNotification: _navController.handleScrollNotification,
          child: shell,
        ),
        bottomNavigationBar: LiquidGlassNavBar(
          controller: _navController,
          currentIndex: shell.currentIndex,
          style: _styleFor(context),
          onTap: (index) => shell.goBranch(
            index,
            // tapping the current tab returns to its first screen
            initialLocation: index == shell.currentIndex,
          ),
          onTabChanged: (_) => _navController.expand(),
          items: const [
            LiquidGlassNavItem(
              icon: CupertinoIcons.house,
              activeIcon: CupertinoIcons.house_fill,
              label: 'Home',
            ),
            LiquidGlassNavItem(
              icon: CupertinoIcons.search,
              label: 'Search',
              badge: NavBadge.count(3), // demo badge, hidden when 0
            ),
            LiquidGlassNavItem(
              icon: CupertinoIcons.person,
              activeIcon: CupertinoIcons.person_fill,
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}