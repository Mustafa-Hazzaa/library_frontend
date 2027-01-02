import '../entities/create_order_item.dart';
import '../entities/order.dart';

abstract class OrdersRepository {
  Future<List<Order>> getOrders();

  Future<List<Order>> getPendingOrders();

  Future<String> cancelOrder(int id);

 Future<void> createOrder(
  List<CreateOrderItem> orderItems, {
  required String address,
  required String paymentMethod,
});
}