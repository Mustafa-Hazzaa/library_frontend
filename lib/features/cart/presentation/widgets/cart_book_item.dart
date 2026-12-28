import 'package:cached_network_image/cached_network_image.dart';
import 'package:library_frontend/features/books/domain/entities/book.dart';
import 'package:material_ui/material_ui.dart';
import 'package:library_frontend/core/widgets/l10n.dart';
 
class CartBookItem extends StatelessWidget {
  const CartBookItem({
    super.key,
    required this.book,
    required this.onOrder,
    required this.selecting,
    required this.selected,
    required this.onToggle,
  });
 
  final Book book;
  final VoidCallback onOrder;
  final bool selecting; 
  final bool selected;
  final VoidCallback onToggle;
 
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final url = book.coverImageUrl;

    final placeholder = ColoredBox(
      color: colors.tertiary,
      child: Icon(Icons.menu_book, color: colors.onTertiary),
    );
 
    return Material(
      color: colors.surface,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: selecting ? onToggle : null,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              if (selecting)
                Checkbox(value: selected, onChanged: (_) => onToggle()),
 
              SizedBox(
                width: 65,
                height: 97,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: url == null || url.isEmpty
                      ? placeholder
                      : CachedNetworkImage(
                          imageUrl: url,
                          fit: BoxFit.cover,
                          errorWidget: (_, _, _) => placeholder,
                        ),
                ),
              ),
              const SizedBox(width: 16),
 
              Expanded(
                child: SizedBox(
                  height: 97,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        book.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: text.titleSmall,
                      ),

                      Text(
                        book.author,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: text.bodyMedium,
                      ),

                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              context.l10n.price('\$${book.price.toStringAsFixed(2)}'),
                              style: text.bodyMedium,
                            ),
                          ),
                          
                          if (!selecting)
                            FilledButton(
                              onPressed: onOrder,
                              style: FilledButton.styleFrom(
                                backgroundColor: colors.tertiary,
                                foregroundColor: colors.onTertiary,
                                visualDensity: VisualDensity.compact,
                              ),
                              child: Text(context.l10n.orderNow),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
 