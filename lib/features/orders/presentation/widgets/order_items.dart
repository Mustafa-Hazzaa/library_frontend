import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/l10n.dart';
import '../../domain/entities/order_item.dart';
import 'order_book_item.dart';

class OrderItems extends StatelessWidget {
  const OrderItems({
    super.key,
    required this.items,
  });

  final List<OrderItem> items;

  static const _ink = Color(0xFF29352F);
  static const _muted = Color(0xFF817967);

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                context.l10n.orderItems,
                style: text.titleLarge?.copyWith(
                  color: _ink,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '${items.length} ${context.l10n.books(items.length)}',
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
            itemCount: items.length,
            itemBuilder: (context, index) {
              return OrderBookItem(
                item: items[index],
              );
            },
          ),
        ),
      ],
    );
  }
}