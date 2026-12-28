import 'package:library_frontend/features/books/data/models/book_model.dart';
import 'package:library_frontend/features/orders/domain/entities/order.dart';
import 'package:library_frontend/features/orders/domain/entities/order_item.dart';

final List<Order> dummyOrders = [
  _order(
    id: 108,
    status: 'rejected',
    date: '2026-12-15',
    total: 60,
    items: [
      _item(7, 'Clean Architecture', 'borrowed', 6, 60),
    ],
  ),
  _order(
    id: 109,
    status: 'rejected',
    date: '2026-12-15',
    total: 60,
    items: [
      _item(7, 'Clean Architecture', 'borrowed', 6, 60),
    ],
  ),
  _order(
    id: 110,
    status: 'rejected',
    date: '2026-12-15',
    total: 60,
    items: [
      _item(7, 'Clean Architecture', 'borrowed', 6, 60),
    ],
  ),
  _order(
    id: 101,
    status: 'pending',
    date: '2026-12-10',
    total: 220,
    items: [
      _item(1, 'Clean Code', 'borrowed', 5, 50),
      _item(2, 'The Pragmatic Programmer', 'borrowed', 5, 50),
      _item(7, 'Clean Architecture', 'borrowed', 6, 60),
      _item(7, 'Clean Architecture', 'borrowed', 6, 60),
    ],
  ),
  _order(
    id: 102,
    status: 'approved',
    date: '2026-12-12',
    total: 70,
    isPaid: true,
    items: [
      _item(3, 'Design Patterns', 'borrowed', 7, 70),
    ],
  ),
  _order(
    id: 103,
    status: 'active',
    date: '2026-12-01',
    total: 100,
    isPaid: true,
    items: [
      _item(4, 'Introduction to Algorithms', 'overdue', 10, 100),
    ],
  ),
  _order(
    id: 104,
    status: 'completed',
    date: '2026-11-20',
    total: 40,
    isPaid: true,
    items: [
      _item(5, 'Flutter Complete Guide', 'returned', 4, 40),
    ],
  ),
  _order(
    id: 105,
    status: 'cancelled',
    date: '2026-12-14',
    total: 30,
    items: [
      _item(6, 'Dart Programming', 'borrowed', 3, 30),
    ],
  ),
  _order(
    id: 106,
    status: 'rejected',
    date: '2026-12-15',
    total: 60,
    items: [
      _item(7, 'Clean Architecture', 'borrowed', 6, 60),
    ],
  ),
  _order(
    id: 107,
    status: 'failed',
    date: '2026-12-16',
    total: 20,
    items: [
      _item(8, 'Refactoring', 'returned', 2, 20),
    ],
  ),
];

Order _order({
  required int id,
  required String status,
  required String date,
  required double total,
  required List<OrderItem> items,
  bool isPaid = false,
}) {
  return Order(
    id: id,
    userId: 1,
    address: 'Damascus, Syria',
    status: status,
    orderedAt: date,
    totalAmount: total,
    isPaid: isPaid,
    items: items,
    paymentMethod: isPaid ? 'paid' : 'unpaid',
    deliveryStatus: 'delivered',
  );
}

OrderItem _item(
  int id,
  String title,
  String status,
  int days,
  int subtotal,
) {
  return OrderItem(
    id: id,
    borrowingDays: days,
    subtotal: subtotal.toDouble(),
    dailyRate: 10,
    status: status,
    dueAt: '2026-12-25',
    book: BookModel(
      id: id,
      title: title,
      description: 'A sample book for testing.',
      available: true,
      publicationYear: 2020,
      averageRating: '4.50',
      genre: 'Programming',
      author: 'Sample Author',
      coverImageUrl: null,
    ).toEntity(),
  );
}