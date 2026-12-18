
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/order_book.dart';


class OrderBookItem extends StatelessWidget {
  const OrderBookItem({
    super.key,
    required this.book,
    required this.rentalDays,
  });

  final OrderBook book;
  final int rentalDays;

  static const _ink = Color(0xFF29352F);
  static const _muted = Color(0xFF817967);
  static const _green = Color(0xFF557B59);
  static const _red = Color(0xFFB65C50);
  static const _line = Color(0xFFD9D0BD);

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final statusColor = book.available ? _green : _red;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: Row(
            children: [
              Container(
                width: 54,
                height: 82,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  gradient: LinearGradient(
                    colors: book.available
                        ? const [
                            Color(0xFFB78362),
                            Color(0xFF80533F),
                          ]
                        : const [
                            Color(0xFF999999),
                            Color(0xFF666666),
                          ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.12),
                      blurRadius: 5,
                      offset: const Offset(2, 3),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      book.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: text.titleMedium?.copyWith(
                        color: _ink,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      book.author,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: text.bodyMedium?.copyWith(
                        color: _muted,
                      ),
                    ),
                    const SizedBox(height: 7),
                    Row(
                      children: [
                        Icon(
                          book.available
                              ? Icons.check_circle
                              : Icons.cancel,
                          size: 15,
                          color: statusColor,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          book.available ? 'Available' : 'Unavailable',
                          style: text.bodySmall?.copyWith(
                            color: statusColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '\$${book.price.toStringAsFixed(2)}',
                    style: text.titleMedium?.copyWith(
                      color: _ink,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '$rentalDays days',
                    style: text.bodySmall?.copyWith(
                      color: _muted,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const Divider(height: 1, color: _line),
      ],
    );
  }
}
