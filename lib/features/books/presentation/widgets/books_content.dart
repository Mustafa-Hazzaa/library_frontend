
import 'package:material_ui/material_ui.dart';

import 'package:library_frontend/l10n/app_localizations.dart';
import '../../domain/entities/book.dart';
import '../providers/books_state.dart';
import 'book_grid.dart';

class BooksContent extends StatelessWidget {
  final BooksState state;
  final VoidCallback onRetry;
  final VoidCallback onRetryLoadMore;
  final ValueChanged<Book> onBookTap;
  final ScrollController scrollController;

  const BooksContent({
    super.key,
    required this.state,
    required this.onRetry,
    required this.onRetryLoadMore,
    required this.onBookTap,
    required this.scrollController,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    if (state.isLoading && state.books.isEmpty) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (state.errorMessage != null && state.books.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.cloud_off_rounded,
              size: 40,
            ),
            const SizedBox(height: 12),
            Text(state.errorMessage!),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: onRetry,
              child: Text(l10n.retry),
            ),
          ],
        ),
      );
    }

    if (state.books.isEmpty) {
      return Center(
        child: Text(l10n.noBooksFound),
      );
    }

    return BooksGrid(
      books: state.books,
      controller: scrollController,
      isLoadingMore: state.isLoadingMore,
      loadingError: !state.isLoadingMore
          ? state.errorMessage
          : null,
      onRetry: onRetryLoadMore,
      onBookTap: onBookTap,
    );
  }
}
