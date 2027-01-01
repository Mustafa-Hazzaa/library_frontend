import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/auth/presentation/providers/auth_notifier.dart';
import '../../features/orders/presentation/screens/admin_orders_screen.dart';
import '../../features/orders/presentation/screens/orders_screen.dart';


class OrdersEntry extends ConsumerWidget {
  const OrdersEntry({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isAdmin = ref.watch(authProvider).isAdmin;

    return isAdmin ? const AdminOrdersScreen() : OrdersScreen();
  }
}