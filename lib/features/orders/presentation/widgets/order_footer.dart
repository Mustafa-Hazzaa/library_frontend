
import 'package:material_ui/material_ui.dart';

class OrderFooter extends StatelessWidget {
  const OrderFooter({
    super.key,
    required this.total,
    required this.status,
  });

  final double total;
  final String status;

  static const _ink = Color(0xFF29352F);
  static const _muted = Color(0xFF817967);
  static const _green = Color(0xFF557B59);

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 18),
      decoration: const BoxDecoration(
        color: Color(0xFFECE4D3),
        border: Border(
          top: BorderSide(color: Color(0xFFD9D0BD)),
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'TOTAL',
                style: text.labelLarge?.copyWith(
                  color: _muted,
                  letterSpacing: 1.5,
                ),
              ),
              Text(
                '\$${total.toStringAsFixed(2)}',
                style: text.headlineSmall?.copyWith(
                  color: _ink,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  'Thank you for choosing Lubab',
                  style: text.bodySmall?.copyWith(
                    color: _muted,
                  ),
                ),
              ),
              Transform.rotate(
                angle: -0.12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: _green,
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Text(
                    status.toUpperCase(),
                    style: text.labelMedium?.copyWith(
                      color: _green,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
