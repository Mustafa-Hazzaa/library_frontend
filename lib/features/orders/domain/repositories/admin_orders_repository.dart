import '../entities/admin_order.dart';

abstract class AdminOrdersRepository {
    Future<List<AdminOrder>> getOrders(
    AdminOrderTab tab, {
    DeliveryFilter delivery = DeliveryFilter.all,
  });

  Future<void> approve(int id);

  Future<void> reject(int id);

  Future<void> ship(int id);

  Future<void> deliver(int id);
}