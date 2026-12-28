
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/l10n.dart';
import '../../domain/entities/order.dart';

class OrderHeader extends StatelessWidget {
  const OrderHeader({super.key, required this.order});

  final Order order;

  static const _ink = Color(0xFF29352F);
  static const _muted = Color(0xFF817967);
  static const _line = Color(0xFFD9D0BD);

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                context.l10n.appTitle,
                style: text.headlineSmall?.copyWith(
                  fontSize: 28,
                  color: _ink,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.calendar_month_rounded,
                        size: 16,
                        color: _muted,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        context.l10n.orderDate,
                        style: text.bodyMedium?.copyWith(color: _muted),
                      ),
                    ],
                  ),
                  Text(
                    order.orderedAt.split('T').first,
                    style: text.titleMedium?.copyWith(
                      color: _ink,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 8),
          const Divider(height: 1, color: _line),
          const SizedBox(height: 8),

          Row(
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.receipt_long_outlined,
                    size: 16,
                    color: _muted,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '${context.l10n.orderId}: # ${order.id}',
                    style: text.bodySmall?.copyWith(
                      color: _muted,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 48),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.location_on_rounded,
                      size: 16,
                      color: _muted,
                    ),
                    const SizedBox(width: 4),
                    Flexible(
                      child: Text(
                        order.address,
                        style: text.bodySmall?.copyWith(color: _muted),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.end,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
