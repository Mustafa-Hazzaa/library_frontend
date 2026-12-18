
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/l10n.dart';

class OrderHeader extends StatelessWidget {
  const OrderHeader({
    super.key,
    required this.index,
    required this.date,
  });

  final int index;
  final DateTime date;

  static const _ink = Color(0xFF29352F);
  static const _muted = Color(0xFF817967);
  static const _line = Color(0xFFD9D0BD);

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    final formattedDate =
        '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year}';

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 22),
          child: Column(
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
                      Text(
                        context.l10n.orderDate,
                        style: text.bodyMedium?.copyWith(
                          color: _muted,
                        ),
                      ),
                      Text(
                        formattedDate,
                        style: text.titleMedium?.copyWith(
                          color: _ink,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 28),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    context.l10n.orderId,
                    style: text.bodyLarge?.copyWith(
                      color: _muted,
                    ),
                  ),
                  Text(
                    '#${index.toString().padLeft(4, '0')}',
                    style: text.titleLarge?.copyWith(
                      color: _ink,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const Divider(
          height: 1,
          color: _line,
        ),
      ],
    );
  }
}
