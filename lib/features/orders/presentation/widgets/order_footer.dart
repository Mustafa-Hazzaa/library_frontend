import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/enums.dart';
import '../../../../core/widgets/l10n.dart';
import '../../domain/entities/order.dart';
import 'bill_stamp.dart';

class OrderFooter extends StatelessWidget {
  const OrderFooter({super.key, required this.order});

  final Order order;
  static const _muted = Color(0xFF817967);
  static const _green = Color(0xFF557B59);

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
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
            Expanded(
              flex: 1,
              child: Center(
                child: BillStamp(
                  status: OrderStatus.values.firstWhere(
                    (e) => e.name == order.status.toLowerCase(),
                    orElse: () => OrderStatus.pending,
                  ),
                  width: 155,
                  angle: -12,
                ),
              ),
            ),

            Container(width: 1, height: 95, color: const Color(0xFFD8C9AE)),

            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    context.l10n.totalAmount,
                    style: TextStyle(
                      color: _muted,
                      fontSize: 13,
                      letterSpacing: 3,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: order.isPaid
                              ? const Color(0xFFE0EBDD)
                              : const Color(0xFFF4DEDA),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              order.isPaid
                                  ? Icons.check_circle_outline
                                  : Icons.money_off_rounded,
                              size: 14,
                              color: order.isPaid
                                  ? _green
                                  : Colors.red.shade700,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              order.isPaid ? 'Paid' : 'Unpaid',
                              style: text.bodySmall?.copyWith(
                                color: order.isPaid
                                    ? _green
                                    : Colors.red.shade700,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 4,),
                      Text(
                        '\$${order.totalAmount.toStringAsFixed(2)}',
                        style: text.headlineMedium?.copyWith(
                          color: _green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 4),

                  Divider(color: const Color(0xFFD8C9AE), height: 1),

                  const SizedBox(height: 4),

                  Text(
                    context.l10n.thanks,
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
