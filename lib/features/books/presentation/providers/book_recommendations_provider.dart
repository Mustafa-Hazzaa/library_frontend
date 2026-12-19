import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/repositories/books_repository_provider.dart';
import '../../domain/entities/book.dart';

part 'book_recommendations_provider.g.dart';

@riverpod
Future<List<Book>> bookRecommendations(
  Ref ref,
  int bookId,
) {
  final repository = ref.watch(booksRepositoryProvider);

  return repository.getBookRecommendations(bookId);
}