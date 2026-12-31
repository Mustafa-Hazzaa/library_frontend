import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/l10n.dart';
import '../../domain/entities/order.dart';

class OrderStatistics extends StatelessWidget {
  const OrderStatistics({super.key, required this.order});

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
              _stat(text, _dailyRates(), context.l10n.pricePerBookPerDay),

              const SizedBox(
                height: 40,
                child: VerticalDivider(width: 16, thickness: 1, color: _line),
              ),

              _stat(
                text,
                order.deliveryStatus,
                context.l10n.deliveryStatus,
                icon: Icons.local_shipping_outlined,
              ),
            ],
          ),
        ),
        const Divider(height: 1, color: _line),
      ],
    );
  }

  String _dailyRates() {
    final rates = order.items.map((i) => i.dailyRate).toList()..sort();
    if (rates.isEmpty) return '-';
    final low = '\$${rates.first.toStringAsFixed(2)}';
    if (rates.first == rates.last) return low;
    return '$low - \$${rates.last.toStringAsFixed(2)}';
  }

  Widget _stat(TextTheme text, String value, String label, {IconData? icon}) {
    return Expanded(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 22, color: _ink),
                const SizedBox(width: 6),
              ],
              Flexible(
                child: Text(
                  value,
                  textAlign: TextAlign.center,
                  style: text.headlineSmall?.copyWith(
                    color: _ink,
                    fontWeight: FontWeight.bold,
                    fontSize: 18
                  ),
                ),
              ),
            ],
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
