
import 'package:material_ui/material_ui.dart';

class OrderStatistics extends StatelessWidget {
  const OrderStatistics({
    super.key,
    required this.bookCount,
    required this.pricePerBookPerDay,
    required this.rentalDays,
  });

  final int bookCount;
  final double pricePerBookPerDay;
  final int rentalDays;

  static const _ink = Color(0xFF29352F);
  static const _muted = Color(0xFF817967);
  static const _line = Color(0xFFD9D0BD);

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Column(
      children: [
        const Divider(height: 1, color: _line),
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 16,
          ),
          child: Row(
            children: [
              _stat(text, '$bookCount', 'Books'),
              _stat(
                text,
                '\$${pricePerBookPerDay.toStringAsFixed(2)}',
                'Price / book / day',
              ),
              _stat(text, '$rentalDays', 'Rental days'),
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
