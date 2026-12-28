import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/dummy_orders.dart';
import '../../data/repositories/orders_repository_provider.dart';
import '../../domain/entities/order.dart';

part 'orders_provider.g.dart';
final usefake = false;
@riverpod
Future<List<Order>> orders(Ref ref) {
  if (usefake) {
    return Future.value(dummyOrders);
  }
  return ref.watch(ordersRepositoryProvider).getOrders();
}

@riverpod
Future<List<Order>> pendingOrders(Ref ref) {
  return ref.watch(ordersRepositoryProvider).getPendingOrders();
}

// @riverpod
// Future<List<Order>> cancelledOrders(Ref ref) {
//   return ref.watch(ordersRepositoryProvider).getCancelledOrders();
// }