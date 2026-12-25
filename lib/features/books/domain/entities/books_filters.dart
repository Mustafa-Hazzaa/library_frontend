import 'package:freezed_annotation/freezed_annotation.dart';

part 'books_filters.freezed.dart';

@freezed
abstract class BooksFilters with _$BooksFilters {
  const BooksFilters._();

  const factory BooksFilters({
    @Default(<String>{}) Set<String> genres,
    @Default(false) bool favoritesOnly,
    @Default(0.0) double minRating,
  }) = _BooksFilters;

  bool get isActive =>
      genres.isNotEmpty || favoritesOnly || minRating > 0;
}