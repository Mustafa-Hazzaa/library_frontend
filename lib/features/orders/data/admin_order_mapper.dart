import '../domain/entities/admin_order.dart';

double _number(dynamic value) => double.tryParse('${value ?? 0}') ?? 0;

DateTime? _date(dynamic value) {
  if (value == null) return null;
  return DateTime.tryParse('$value')?.toLocal();
}

class AdminOrderMapper {
  static AdminOrder fromJson(Map<String, dynamic> json) {
    final user = json['user'];
    final rawItems = json['order_items'];

    final items = <AdminOrderItem>[];
    if (rawItems is List) {
      for (final raw in rawItems) {
        if (raw is! Map) continue;
        final book = raw['book'];
        items.add(
          AdminOrderItem(
            id: int.tryParse('${raw['id']}') ?? 0,
            bookTitle: book is Map ? '${book['title'] ?? ''}' : '',
            days: int.tryParse('${raw['borrowing_days'] ?? 0}') ?? 0,
            subtotal: _number(raw['subtotal']),
          ),
        );
      }
    }
   final rawName = json['user_name'] ?? (user is Map ? user['name'] : null);

    return AdminOrder(
      id: int.tryParse('${json['id']}') ?? 0,
      userId: int.tryParse('${json['user_id']}') ?? 0,
      userName: rawName == null ? null : '$rawName',
      status: '${json['status'] ?? ''}'.toLowerCase(),
      totalAmount: _number(json['total_amount']),
      isPaid: json['is_paid'] == true,
      paymentMethod: json['payment_method'] == null
          ? null
          : '${json['payment_method']}',
      address: json['address'] == null ? null : '${json['address']}',
      orderedAt: _date(json['ordered_at']),
      approvedAt: _date(json['approved_at']),
      deliveryStatus: json['delivery_status'] == null
          ? null
          : '${json['delivery_status']}',
      items: items,
    );
  }
}