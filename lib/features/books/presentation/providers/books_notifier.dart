
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/errors/exceptions/app_exception.dart';
import '../../data/repositories/books_repository_provider.dart';
import '../../domain/entities/books_page.dart';
import 'books_state.dart';

part 'books_notifier.g.dart';

@riverpod
class BooksNotifier extends _$BooksNotifier {
  int _requestId = 0;

  @override
  BooksState build() {
    return const BooksState();
  }

  Future<void> loadBooks() async {
    if (state.isLoading || state.isLoadingMore) return;

    final requestId = ++_requestId;

    state = state.copyWith(
      isLoading: true,
      errorMessage: null,
    );

    try {
      final repository = ref.read(booksRepositoryProvider);

      final BooksPage result = await repository.getBooks(
        page: 1,
        search: state.search,
        genre: state.genre,
      );

      if (requestId != _requestId) return;

      state = state.copyWith(
        books: result.books,
        currentPage: result.currentPage,
        hasMore: result.hasMorePages,
        isLoading: false,
        errorMessage: null,
      );
    } catch (error) {
      if (requestId != _requestId) return;

      state = state.copyWith(
        isLoading: false,
        errorMessage: _getErrorMessage(error),
      );
    }
  }

  Future<void> loadMore() async {
    if (state.isLoading ||
        state.isLoadingMore ||
        !state.hasMore ||
        state.books.isEmpty) {
      return;
    }

    final requestId = _requestId;
    final nextPage = state.currentPage + 1;

    state = state.copyWith(
      isLoadingMore: true,
      errorMessage: null,
    );

    try {
      final repository = ref.read(booksRepositoryProvider);

      final result = await repository.getBooks(
        page: nextPage,
        search: state.search,
        genre: state.genre,
      );

      if (requestId != _requestId) return;

      state = state.copyWith(
        books: [...state.books, ...result.books],
        currentPage: result.currentPage,
        hasMore: result.hasMorePages,
        isLoadingMore: false,
        errorMessage: null,
      );
    } catch (error) {
      if (requestId != _requestId) return;

      state = state.copyWith(
        isLoadingMore: false,
        errorMessage: _getErrorMessage(error),
      );
    }
  }

  Future<void> searchBooks(String query) async {
    final newQuery = query.trim();

    if (newQuery == state.search) return;

    _resetForNewQuery(
      search: newQuery,
      genre: state.genre,
    );

    await loadBooks();
  }

  Future<void> filterByGenre(String? genre) async {
    if (genre == state.genre) return;

    _resetForNewQuery(
      search: state.search,
      genre: genre,
    );

    await loadBooks();
  }

  // Refresh using the current search and genre.
  Future<void> refresh() async {
    _resetForNewQuery(
      search: state.search,
      genre: state.genre,
    );

    await loadBooks();
  }

  // Reset pagination and invalidate previous requests.
  void _resetForNewQuery({
    required String search,
    required String? genre,
  }) {
    _requestId++;

    state = state.copyWith(
      books: [],
      currentPage: 1,
      hasMore: true,
      isLoading: false,
      isLoadingMore: false,
      errorMessage: null,
      search: search,
      genre: genre,
    );
  }

  // Convert exceptions into messages suitable for the UI.
  String _getErrorMessage(Object error) {
    if (error is AppException) {
      return error.message;
    }

    return 'Something went wrong. Please try again.';
  }
}
