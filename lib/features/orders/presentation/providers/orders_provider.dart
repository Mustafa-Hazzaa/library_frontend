import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/repositories/orders_repository_provider.dart';
import '../../domain/entities/order.dart';

part 'orders_provider.g.dart';

@riverpod
class OrderController extends _$OrderController {
  @override
  Future<List<Order>> build() {
    return ref.watch(ordersRepositoryProvider).getOrders();
  }

  Future<List<Order>> getPendingOrders() {
    return ref.read(ordersRepositoryProvider).getPendingOrders();
  }

  Future<String> cancelOrder(int id) async {
    final repository = ref.read(ordersRepositoryProvider);

    state = const AsyncLoading();

    try {
      final message = await repository.cancelOrder(id);
      final orders = await repository.getOrders();

      state = AsyncData(orders);

      return message;
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
      rethrow;
    }
  }
}
