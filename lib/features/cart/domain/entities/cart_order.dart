enum PaymentMethod { cash, shamCash }

class CartOrderItem {
  const CartOrderItem({
    required this.bookId,
    required this.title,
    required this.days,
  });
 
  final int bookId;
  final String title;
  final int days;

  Map<String, dynamic> toJson() => {'book_id': bookId, 'days': days};
}

class CartOrder {
  const CartOrder({
    required this.items,
    required this.orderDate,
    required this.location,
    required this.payment,
  });
 
  final List<CartOrderItem> items;
  final DateTime orderDate;
  final String location;
  final PaymentMethod payment;

  Map<String, dynamic> toJson() => {
        'order_date': orderDate.toIso8601String(),
        'location': location,
        'payment_method': payment.name,
        'items': items.map((item) => item.toJson()).toList(),
      };
}
 