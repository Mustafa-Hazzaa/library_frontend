import '../../../../core/errors/app_exception.dart';
import '../../../books/domain/entities/book.dart';
import '../../domain/entities/create_order_item.dart';
import '../../domain/entities/order.dart';
import '../../domain/entities/order_item.dart';
import '../../domain/repositories/books_repository.dart';
import '../dummy_orders.dart';

class FakeOrdersRepository implements OrdersRepository {
  FakeOrdersRepository(this._findBook);

  final Book Function(int id) _findBook;
  final List<Order> _orders = [...dummyOrders];

  Future<void> _wait() => Future.delayed(const Duration(milliseconds: 700));

  @override
  Future<List<Order>> getOrders() async {
    await _wait();
    return [..._orders];
  }

  @override
  Future<List<Order>> getPendingOrders() async {
    await _wait();
    return _orders.where((o) => o.status == 'pending').toList();
  }

  @override
  Future<String> cancelOrder(int id) async {
    await _wait();
    final i = _orders.indexWhere((o) => o.id == id);
    if (i == -1) throw const NotFoundException();
    final old = _orders[i];
    _orders[i] = Order(
      id: old.id,
      userId: old.userId,
      status: 'cancelled',
      totalAmount: old.totalAmount,
      orderedAt: old.orderedAt,
      items: old.items,
      address: old.address,
      isPaid: old.isPaid,
      paymentMethod: old.paymentMethod,
      deliveryStatus: old.deliveryStatus,
    );
    return 'Order cancelled';
  }

@override
Future<void> createOrder(
  List<CreateOrderItem> orderItems, {
  required String address,
  required String paymentMethod,
}) async {
  await _wait();

  final now = DateTime.now();
  String date(DateTime d) => d.toIso8601String().substring(0, 10);

  final items = [
    for (final item in orderItems)
      OrderItem(
        id: item.bookId,
        borrowingDays: item.borrowingDays,
        subtotal: _findBook(item.bookId).price * item.borrowingDays,
        dailyRate: _findBook(item.bookId).price,
        status: 'pending',
        dueAt: date(now.add(Duration(days: item.borrowingDays))),
        book: _findBook(item.bookId),
      ),
  ];

  final order = Order(
    id: now.millisecondsSinceEpoch,
    userId: 1,
    status: 'pending',
    totalAmount: items.fold<double>(
      0,
      (sum, item) => sum + item.subtotal,
    ),
    orderedAt: date(now),
    items: items,
    address: address,
    isPaid: false,
    paymentMethod: paymentMethod,
    deliveryStatus: 'pending',
  );

  _orders.insert(0, order);
}
}
