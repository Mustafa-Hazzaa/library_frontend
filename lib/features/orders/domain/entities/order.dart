import 'order_item.dart';

class Order {
Order({
    required this.id,
    required this.userId,
    required this.status,
    required this.totalAmount,
    required this.borrowedAt,
    required this.dailyRate,
    required this.items,
    required this.address,
    required this.isPaid,
    required this.paymentMethod,
    required this.deliveryStatus,
  });

  final int id;
  final int userId;
  final List<OrderItem> items;
  final double totalAmount;
  final String borrowedAt;
  final double dailyRate;
  final String status;
  final String address;
  final bool isPaid;
  final String paymentMethod;
  final String deliveryStatus;
}