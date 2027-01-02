enum AdminOrderTab { pending, approved, rejected }

enum DeliveryFilter {
  all,
  pending,
  preparing,
  shipped,
  delivered;
  String? get apiValue => this == DeliveryFilter.all ? null : name;
}

class AdminOrderItem {
  const AdminOrderItem({
    required this.id,
    required this.bookTitle,
    required this.days,
    required this.subtotal,
  });

  final int id;
  final String bookTitle;
  final int days;
  final double subtotal;
}

class AdminOrder {
  const AdminOrder({
    required this.id,
    required this.userId,
    required this.status,
    required this.totalAmount,
    required this.isPaid,
    required this.items,
    this.userName,
    this.paymentMethod,
    this.address,
    this.orderedAt,
    this.approvedAt,
    this.deliveryStatus,
  });

  final int id;
  final int userId;


  final String? userName;
  final String status;
  final double totalAmount;
  final bool isPaid;
  final String? paymentMethod;
  final String? address;
  final DateTime? orderedAt;
  final DateTime? approvedAt;
  final String? deliveryStatus;
  final List<AdminOrderItem> items;
}