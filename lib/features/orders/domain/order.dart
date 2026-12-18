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
  });

  final int id;
  final int userId;
  final List<OrderItem> items;
  final double totalAmount;
  final String borrowedAt;
  final double dailyRate;
  final String status;
}