import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/admin_orders_providers.dart';
import '../../domain/entities/admin_order.dart';

part 'admin_orders_notifier.g.dart';

@riverpod
class AdminOrderTabNotifier extends _$AdminOrderTabNotifier {
  @override
  AdminOrderTab build() => AdminOrderTab.pending;

  void set(AdminOrderTab tab) => state = tab;
}

@riverpod
class DeliveryFilterNotifier extends _$DeliveryFilterNotifier {
  @override
  DeliveryFilter build() => DeliveryFilter.all;

  void set(DeliveryFilter filter) => state = filter;
}

@riverpod
Future<List<AdminOrder>> adminOrders(
  Ref ref,
  AdminOrderTab tab,
  DeliveryFilter delivery,
) {
  return ref
      .watch(adminOrdersRepositoryProvider)
      .getOrders(tab, delivery: delivery);
}