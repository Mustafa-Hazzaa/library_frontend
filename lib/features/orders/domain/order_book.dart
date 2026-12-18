
class OrderBook {
  const OrderBook({
    required this.title,
    required this.author,
    required this.price,
    required this.available,
  });

  final String title;
  final String author;
  final double price;
  final bool available;
}
