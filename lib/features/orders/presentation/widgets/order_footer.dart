import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/enums.dart';
import '../../domain/entities/order.dart';
import 'bill_stamp.dart';

class OrderFooter extends StatelessWidget {
  const OrderFooter({super.key, required this.order});

  final Order order;
  static const _ink = Color(0xFF29352F);
  static const _muted = Color(0xFF817967);
  static const _green = Color(0xFF557B59);

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      decoration: BoxDecoration(
        color: const Color(0xFFF0E8D6),
        border: Border(
          top: BorderSide(color: const Color(0xFFDED2BC), width: 1),
        ),
      ),
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Left: Status stamp only
            Expanded(
              flex: 1,
              child: Center(
                child: BillStamp(
                  status: BillStatus.values.firstWhere(
                    (e) => e.name == order.status.toLowerCase(),
                    orElse: () => BillStatus.pending,
                  ),
                  width: 155,
                  angle: -6,
                ),
              ),
            ),

            // Vertical divider
            Container(width: 1, height: 110, color: const Color(0xFFD8C9AE)),

            const SizedBox(width: 18),

            // Right: Total information
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'TOTAL',
                    style: TextStyle(
                      color: _muted,
                      fontSize: 13,
                      letterSpacing: 3,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    '\$${order.totalAmount.toStringAsFixed(2)}',
                    style: text.headlineMedium?.copyWith(
                      color: _green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Divider(color: const Color(0xFFD8C9AE), height: 1),

                  const SizedBox(height: 12),

                  Text(
                    'Thank you for choosing Lubab',
                    textAlign: TextAlign.end,
                    style: text.bodySmall?.copyWith(color: _muted),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
