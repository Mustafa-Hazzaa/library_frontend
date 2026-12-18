
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/order_book.dart';
import 'customer_info.dart';
import 'order_footer.dart';
import 'order_header.dart';
import 'order_items.dart';
import 'order_statistics.dart';

class OrderPage extends StatelessWidget {
  const OrderPage({super.key, required this.index});

  final int index;

  static const _books = [
    OrderBook(
      title: 'The Old Man and the Sea',
      author: 'Ernest Hemingway',
      price: 14,
      available: true,
    ),
    OrderBook(
      title: 'The Little Prince',
      author: 'Antoine de Saint-Exupéry',
      price: 14,
      available: true,
    ),
    OrderBook(
      title: '1984',
      author: 'George Orwell',
      price: 14,
      available: true,
    ),
    OrderBook(
      title: 'Animal Farm',
      author: 'George Orwell',
      price: 14,
      available: false,
    ),
    OrderBook(
      title: 'The Alchemist',
      author: 'Paulo Coelho',
      price: 14,
      available: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFF4EDDC),
            Color(0xFFF8F3E7),
            Color(0xFFF1EBDD),
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          OrderHeader(
            index: index,
            date: DateTime.now(),
          ),
          const CustomerInfo(
            name: 'Ahmad Al-Hassan',
            address: 'Damascus, Al-Midan',
          ),
          const OrderStatistics(
            bookCount: 5,
            pricePerBookPerDay: 2,
            rentalDays: 7,
          ),
          const Expanded(
            child: OrderItems(
              books: _books,
              rentalDays: 7,
            ),
          ),
          const OrderFooter(
            total: 70,
            status: 'Confirmed',
          ),
        ],
      ),
    );
  }
}
