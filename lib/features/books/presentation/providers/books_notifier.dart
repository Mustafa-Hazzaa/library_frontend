import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:library_frontend/features/auth/presentation/providers/auth_notifier.dart';

import '../../../../core/errors/app_exception.dart';

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../profile/presentation/widgets/language_selector.dart';
import '../../data/repositories/books_repository_provider.dart';
import '../../domain/entities/book.dart';
import '../../domain/entities/books_filters.dart';
import '../../domain/entities/books_page.dart';
import 'books_state.dart';
import 'genres_provider.dart';

part 'books_notifier.g.dart';

@Riverpod(keepAlive: true)
class BooksNotifier extends _$BooksNotifier {
  int _requestId = 0;
  Timer? _searchDebounce;

  final Map<String, _BooksCacheEntry> _cache = {};

  @override
  BooksState build() {
    ref.listen(localeProvider, (_, _) {
      _cache.clear();
      state = state.copyWith(books: [], currentPage: 1, hasMore: false);
      loadBooks();
    });
    ref.read(genresProvider);
    ref.onDispose(() {
      _searchDebounce?.cancel();
      _requestId++;
    });
    ref.watch(authProvider.select((s) => s.user?.id));
    
    return const BooksState();
  }

  Future<void> loadBooks() async {
    final requestId = ++_requestId;

    final search = state.search;
    final filters = state.filters;
    final cacheKey = _getCacheKey(search, filters);

    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      final repository = ref.read(booksRepositoryProvider);

      final BooksPage result = await repository.getBooks(
        page: 1,
        search: search,
        filters: filters,
      );

      if (requestId != _requestId) return;

      state = state.copyWith(
        books: result.books,
        currentPage: result.currentPage,
        hasMore: result.hasMorePages,
        isLoading: false,
        errorMessage: null,
      );

      _saveCache(cacheKey);
    } catch (error) {
      debugPrint('loadBooks failed: $error');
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
    final search = state.search;
    final filters = state.filters;
    final cacheKey = _getCacheKey(search, filters);
    final nextPage = state.currentPage + 1;

    state = state.copyWith(isLoadingMore: true, errorMessage: null);

    try {
      final repository = ref.read(booksRepositoryProvider);

      final result = await repository.getBooks(
        page: nextPage,
        search: search,
        filters: filters,
      );

      if (requestId != _requestId) return;

      state = state.copyWith(
        books: [...state.books, ...result.books],
        currentPage: result.currentPage,
        hasMore: result.hasMorePages,
        isLoadingMore: false,
        errorMessage: null,
      );

      _saveCache(cacheKey);
    } catch (error) {
      if (requestId != _requestId) return;

      state = state.copyWith(
        isLoadingMore: false,
        errorMessage: _getErrorMessage(error),
      );
    }
  }

  void searchBooks(String query) {
    final newQuery = query.trim();

    if (newQuery == state.search) return;

    _switchQuery(search: newQuery, filters: state.filters);

    final requestId = _requestId;

    _searchDebounce = Timer(const Duration(milliseconds: 400), () {
      if (requestId != _requestId) return;
      loadBooks();
    });
  }

  Future<void> applyFilters(BooksFilters filters) async {
    if (filters == state.filters) return;

    _switchQuery(search: state.search, filters: filters);

    await loadBooks();
  }

  Future<void> refresh() async {
    _searchDebounce?.cancel();
    await loadBooks();
  }

  void _switchQuery({required String search, required BooksFilters filters}) {
    _searchDebounce?.cancel();

    _requestId++;

    final cacheKey = _getCacheKey(search, filters);
    final cached = _cache[cacheKey];

    if (cached != null) {
      state = state.copyWith(
        books: cached.books,
        currentPage: cached.currentPage,
        hasMore: cached.hasMore,
        search: search,
        filters: filters,
        isLoading: true,
        isLoadingMore: false,
        errorMessage: null,
      );
    } else {
      state = state.copyWith(
        books: [],
        currentPage: 1,
        hasMore: false,
        search: search,
        filters: filters,
        isLoading: true,
        isLoadingMore: false,
        errorMessage: null,
      );
    }
  }

  String _getCacheKey(String search, BooksFilters filters) {
    final genres = filters.genres.map((g) => g.trim().toLowerCase()).toList()
      ..sort();

    return '${search.trim().toLowerCase()}'
        '::${genres.join(',')}'
        '::${filters.favoritesOnly}'
        '::${filters.minRating}';
  }

  void _saveCache(String key) {
    state = state.copyWith();

    _cache[key] = _BooksCacheEntry(
      books: List<Book>.unmodifiable(state.books),
      currentPage: state.currentPage,
      hasMore: state.hasMore,
    );
  }

  String _getErrorMessage(Object error) {
    if (error is AppException) {
      return error.message ?? error.code.name;
    }

    return 'Something went wrong. Please try again.';
  }
}

class _BooksCacheEntry {
  final List<Book> books;
  final int currentPage;
  final bool hasMore;

  const _BooksCacheEntry({
    required this.books,
    required this.currentPage,
    required this.hasMore,
  });
}
