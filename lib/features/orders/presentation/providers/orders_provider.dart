import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/repositories/orders_repository_provider.dart';
import '../../domain/entities/order.dart';

part 'orders_provider.g.dart';

@riverpod
Future<List<Order>> orders(Ref ref) {
  return ref.watch(ordersRepositoryProvider).getOrders();
}

@riverpod
Future<List<Order>> pendingOrders(Ref ref) {
  return ref.watch(ordersRepositoryProvider).getPendingOrders();
}