
import 'package:material_ui/material_ui.dart';

class CustomerInfo extends StatelessWidget {
  const CustomerInfo({
    super.key,
    required this.name,
    required this.address,
  });

  final String name;
  final String address;

  static const _ink = Color(0xFF29352F);
  static const _muted = Color(0xFF817967);

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 18,
      ),
      child: Row(
        children: [
          Expanded(
            child: _infoColumn(text, 'CUSTOMER', name),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _infoColumn(text, 'ADDRESS', address),
          ),
        ],
      ),
    );
  }

  Widget _infoColumn(
    TextTheme text,
    String label,
    String value,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: text.labelMedium?.copyWith(
            color: _muted,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          value,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: text.titleMedium?.copyWith(
            color: _ink,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
