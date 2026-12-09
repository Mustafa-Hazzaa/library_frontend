import 'package:library_frontend/features/books/domain/entities/book.dart';
import 'package:library_frontend/features/books/presentation/widgets/cart_book_item.dart';
import 'package:material_ui/material_ui.dart';
 
class CartBookList extends StatelessWidget {
  const CartBookList({
    super.key,
    required this.books,
    required this.onRemoveBook,
    required this.onOrderBook,
  });
 
  final List<Book> books;
  final void Function(Book book) onRemoveBook;
  final void Function(Book book) onOrderBook;
 
  @override
  Widget build(BuildContext context) {
    // ListView.builder only builds the items that are visible,
    // .separated also lets us put space between them.
    return ListView.separated(
      itemCount: books.length,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      
      itemBuilder: (ctx, index) {
        final book = books[index];
 
        return Dismissible(
          key: ValueKey(book.id),
          onDismissed: (direction) {
            onRemoveBook(book);
          },

          background: Container(
            alignment: AlignmentDirectional.centerEnd,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.error,
              borderRadius: BorderRadius.circular(24),
            ),

            child: Icon(
              Icons.delete_outline,
              color: Theme.of(context).colorScheme.onError,
            ),
          ),

          child: CartBookItem(
            book: book,
            onOrder: () => onOrderBook(book),
          ),
        );
      },
    );
  }
}