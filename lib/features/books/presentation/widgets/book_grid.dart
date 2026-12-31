
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/book.dart';
import 'book_card.dart';

class BooksGrid extends StatelessWidget {
  final List<Book> books;
  final ScrollController? controller;
  final bool isLoadingMore;
  final String? loadingError;
  final VoidCallback? onRetry;
  final ValueChanged<Book>? onBookTap;

  const BooksGrid({
    super.key,
    required this.books,
    this.controller,
    this.isLoadingMore = false,
    this.loadingError,
    this.onRetry,
    this.onBookTap,
  });

  @override
  Widget build(BuildContext context) {
    if (books.isEmpty) {
      return const Center(
        child: Text('No books found'),
      );
    }

    return GridView.builder(
      controller: controller,
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.58,
      ),
      itemCount: books.length + (isLoadingMore || loadingError != null ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == books.length) {
          if (loadingError != null) {
            return Center(
              child: TextButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: const Text('Retry loading'),
              ),
            );
          }

          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        final book = books[index];

        return BookCard(
          book: book,
          onTap: () => onBookTap?.call(book),
        );
      },
    );
  }
}
