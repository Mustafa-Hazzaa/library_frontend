
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/order_book.dart';
import 'order_book_item.dart';

class OrderItems extends StatelessWidget {
  const OrderItems({
    super.key,
    required this.books,
    required this.rentalDays,
  });

  final List<OrderBook> books;
  final int rentalDays;

  static const _ink = Color(0xFF29352F);
  static const _muted = Color(0xFF817967);

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Order items',
                style: text.titleLarge?.copyWith(
                  color: _ink,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '${books.length} items',
                style: text.bodyMedium?.copyWith(
                  color: _muted,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: books.length,
            itemBuilder: (context, index) {
              return OrderBookItem(
                book: books[index],
                rentalDays: rentalDays,
              );
            },
          ),
        ),
      ],
    );
  }
}
