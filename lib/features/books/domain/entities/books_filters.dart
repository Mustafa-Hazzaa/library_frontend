class BooksFilters {
  const BooksFilters({
    this.genres = const {},
    this.favoritesOnly = false,
    this.minRating = 0,
  });

  final Set<String> genres;
  final bool favoritesOnly;
  final double minRating;

  bool get isActive => genres.isNotEmpty || favoritesOnly || minRating > 0;

  BooksFilters copyWith({
    Set<String>? genres,
    bool? favoritesOnly,
    double? minRating,
  }) =>
      BooksFilters(
        genres: genres ?? this.genres,
        favoritesOnly: favoritesOnly ?? this.favoritesOnly,
        minRating: minRating ?? this.minRating,
      );
}