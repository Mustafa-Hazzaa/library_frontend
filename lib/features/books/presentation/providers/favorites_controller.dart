import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/repositories/books_repository_provider.dart';

part 'favorites_controller.g.dart';

@riverpod
class FavoritesController extends _$FavoritesController {
  @override
  bool build() => false;

  Future<void> toggleFavorite({
    required int bookId,
    required bool isFavorite,
  }) async {
    final repository = ref.read(booksRepositoryProvider);

    if (isFavorite) {
      await repository.removeFromFavorites(bookId);
    } else {
      await repository.addToFavorites(bookId);
    }
  }
}