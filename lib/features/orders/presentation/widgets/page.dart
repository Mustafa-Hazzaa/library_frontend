import 'package:material_ui/material_ui.dart';

import '../../domain/entities/order.dart';
import 'order_footer.dart';
import 'order_header.dart';
import 'order_items.dart';
import 'order_statistics.dart';

class OrderPage extends StatelessWidget {
  const OrderPage({
    super.key,
    required this.index,
    required this.order,
  });

  final int index;
  final Order order;

  @override
  Widget build(BuildContext context) {
    final rentalDays = order.items.isEmpty
        ? 0
        : order.items
            .map((item) => item.borrowingDays)
            .reduce((a, b) => a > b ? a : b);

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
            order: order,
          ),
          OrderStatistics(
            order: order,
          ),
          Expanded(
            child: OrderItems(
              items: order.items,
            ),
          ),
          OrderFooter(
            order: order,
          ),
        ],
      ),
    );
  }
}