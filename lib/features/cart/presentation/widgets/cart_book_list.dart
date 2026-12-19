import 'package:library_frontend/features/books/domain/entities/book.dart';
import 'package:material_ui/material_ui.dart';
 
import 'package:library_frontend/features/cart/presentation/widgets/cart_book_item.dart';
 
class CartBookList extends StatelessWidget {
  const CartBookList({
    super.key,
    required this.books,
    required this.selecting,
    required this.selectedIds,
    required this.onRemoveBook,
    required this.onOrderBook,
    required this.onToggleBook,
  });
 
  final List<Book> books;
  final bool selecting;
  final Set<int> selectedIds;
  final void Function(Book book) onRemoveBook;
  final void Function(Book book) onOrderBook;
  final void Function(Book book) onToggleBook;
 
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
 
    return ListView.separated(
      itemCount: books.length,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (ctx, index) {
        final book = books[index];
 
        return Dismissible(
          key: ValueKey(book.id),
          onDismissed: (direction) => onRemoveBook(book),
          background: Container(
            alignment: AlignmentDirectional.centerEnd,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            decoration: BoxDecoration(
              color: colors.error,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Icon(Icons.delete_outline, color: colors.onError),
          ),
          child: CartBookItem(
            book: book,
            selecting: selecting,
            selected: selectedIds.contains(book.id),
            onOrder: () => onOrderBook(book),
            onToggle: () => onToggleBook(book),
          ),
        );
      },
    );
  }
}
 