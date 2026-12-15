import 'package:material_ui/material_ui.dart';
 
import '../../domain/entities/book.dart';
 
class CartBookItem extends StatelessWidget {
  const CartBookItem({
    super.key,
    required this.book,
    required this.onOrder,
  });
 
  final Book book;
  final VoidCallback onOrder;
 
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
 
    return Container(
      padding: const EdgeInsets.all(16),
      
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(24),
      ),

      child: Row(
        children: [
          //cover placeholder
          Container(
            width: 65,
            height: 97,

            decoration: BoxDecoration(
              color: colors.tertiary,
              borderRadius: BorderRadius.circular(6),
            ),

            child: Icon(Icons.menu_book, color: colors.onTertiary),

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
                          'Price \$${book.price.toStringAsFixed(2)}',
                          style: text.bodyMedium,
                        ),
                      ),

                      FilledButton(
                        onPressed: onOrder,
                        style: FilledButton.styleFrom(
                          backgroundColor: colors.tertiary,
                          foregroundColor: colors.onTertiary,
                          visualDensity: VisualDensity.compact,
                        ),
                        child: const Text('Order Now'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}