import '../../../books/domain/entities/book.dart';

class OrderItem {
  const OrderItem({
    required this.id,
    required this.dueAt,
    required this.borrowingDays,
    required this.subtotal,
    required this.dailyRate,
    required this.status,
    required this.book,
  });

  final int id;
  final String? dueAt;
  final int borrowingDays;
  final double subtotal;
  final double dailyRate;
  final String status;
  final Book book;
}