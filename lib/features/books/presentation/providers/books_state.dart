import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/book.dart';
import '../../domain/entities/books_filters.dart';

part 'books_state.freezed.dart';

@freezed
abstract class BooksState with _$BooksState {
  const factory BooksState({
    @Default([]) List<Book> books,
    @Default(false) bool isLoading,
    @Default(false) bool isLoadingMore,
    @Default(false) bool hasMore,
    @Default(1) int currentPage,
    @Default('') String search,
    @Default(BooksFilters()) BooksFilters filters,
    String? errorMessage,
  }) = _BooksState;
}