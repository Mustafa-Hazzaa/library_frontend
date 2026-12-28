import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/l10n.dart';
import '../../domain/entities/order.dart';

class OrderStatistics extends StatelessWidget {
  const OrderStatistics({
    super.key,
    required this.order,
  });

  final Order order;

  static const _ink = Color(0xFF29352F);
  static const _muted = Color(0xFF817967);
  static const _line = Color(0xFFD9D0BD);

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
          child: Row(
            children: [
              _stat(
                text,
                '\$${order.dailyRate.toStringAsFixed(2)}',
                context.l10n.pricePerBookPerDay,
              ),

              const SizedBox(
                height: 40,
                child: VerticalDivider(
                  width: 16,
                  thickness: 1,
                  color: _line,
                ),
              ),

              _stat(
                text,
                order.deliveryStatus,
                context.l10n.deliveryStatus,
              ),
            ],
          ),
        ),
        const Divider(height: 1, color: _line),
      ],
    );
  }

  Widget _stat(TextTheme text, String value, String label) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            textAlign: TextAlign.center,
            style: text.headlineSmall?.copyWith(
              color: _ink,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            textAlign: TextAlign.center,
            style: text.bodySmall?.copyWith(color: _muted),
          ),
        ],
      ),
    );
  }
}