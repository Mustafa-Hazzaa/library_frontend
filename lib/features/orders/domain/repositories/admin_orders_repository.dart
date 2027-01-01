import '../entities/admin_order.dart';

abstract class AdminOrdersRepository {
  Future<List<AdminOrder>> getOrders(AdminOrderTab tab);

  Future<void> approve(int id);

  Future<void> reject(int id);
}