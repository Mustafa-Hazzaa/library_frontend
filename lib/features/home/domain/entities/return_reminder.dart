import 'package:library_frontend/features/orders/domain/entities/order.dart';

class ReturnReminder {
  const ReturnReminder({
    required this.bookTitle,
    required this.dueDate,
    required this.daysLeft,
  });
 
  final String bookTitle;
  final DateTime dueDate;
  final int daysLeft;
 
  bool get isOverdue => daysLeft < 0;
 
  static ReturnReminder? fromOrders(List<Order> orders) {
    final now = DateTime.now();
    final today = DateTime.utc(now.year, now.month, now.day);
    ReturnReminder? nearest;
 
    for (final order in orders) {
      if (order.status != 'active') continue;
 
      for (final item in order.items) {
        if (item.status == 'returned') continue;
 
        final due = DateTime.tryParse(item.dueAt);
        if (due == null) continue;
 
        final dueDay = DateTime.utc(due.year, due.month, due.day);
        if (nearest == null || dueDay.isBefore(nearest.dueDate)) {
          nearest = ReturnReminder(
            bookTitle: item.book.title,
            dueDate: dueDay,
            daysLeft: dueDay.difference(today).inDays,
          );
        }
      }
    }
    return nearest;
  }
}
 