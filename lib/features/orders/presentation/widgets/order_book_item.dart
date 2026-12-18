import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/enums.dart';
import '../../../../core/widgets/l10n.dart';
import '../../domain/entities/order_item.dart';

class OrderBookItem extends StatelessWidget {
  const OrderBookItem({super.key, required this.item});

  final OrderItem item;

  static const _ink = Color(0xFF29352F);
  static const _muted = Color(0xFF817967);
  static const _green = Color(0xFF557B59);
  static const _red = Color(0xFFB65C50);
  static const _line = Color(0xFFD9D0BD);

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    final bookDetails = item.book;

    final statusColor = bookDetails.available ? _green : _red;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: Row(
            children: [
              CachedNetworkImage(
                imageUrl: bookDetails.coverImageUrl ?? "https://m.media-amazon.com/images/I/617lxveUjYL._AC_UF1000,1000_QL80_.jpg",
                width: 54,
                height: 82,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  width: 54,
                  height: 82,
                  color: _muted,
                  child: const Center(
                    child: SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  ),
                ),
                errorWidget: (context, url, error) => Container(
                  width: 54,
                  height: 82,
                  color: _muted,
                  child: const Icon(
                    Icons.menu_book_rounded,
                    color: Colors.grey,
                    size: 26,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      bookDetails.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: text.titleMedium?.copyWith(
                        color: _ink,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      bookDetails.author,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: text.bodyMedium?.copyWith(color: _muted),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Text(
                          item.status,
                          style: text.bodySmall?.copyWith(
                            color: ItemStatus.values
                                .firstWhere(
                                  (e) => e.name == item.status.toLowerCase(),
                                  orElse: () => ItemStatus.pending,
                                )
                                .color,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '\$${item.subtotal.toStringAsFixed(2)}',
                    style: text.titleMedium?.copyWith(
                      color: _ink,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '${item.borrowingDays} ${context.l10n.days(item.borrowingDays)}',
                    textAlign: TextAlign.start,
                    style: text.bodySmall?.copyWith(color: _muted),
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
