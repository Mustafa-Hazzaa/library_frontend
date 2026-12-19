import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/dummy_orders.dart';
import '../../data/repositories/orders_repository_provider.dart';
import '../../domain/entities/order.dart';

part 'orders_provider.g.dart';

@riverpod
Future<List<Order>> orders(Ref ref) {
  // return ref.watch(ordersRepositoryProvider).getOrders();
   return Future.value(dummyOrders);
}

@riverpod
Future<List<Order>> pendingOrders(Ref ref) {
  return ref.watch(ordersRepositoryProvider).getPendingOrders();
}