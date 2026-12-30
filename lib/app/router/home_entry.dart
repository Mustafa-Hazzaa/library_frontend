import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/auth/presentation/providers/auth_notifier.dart';
import '../../features/dashboard/presentation/screens/dashboard_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';

class HomeEntry extends ConsumerWidget {
  const HomeEntry({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isAdmin = ref.watch(authProvider).isAdmin;

    return isAdmin ? const DashboardScreen(embedded: true) : const HomeScreen();
  }
}