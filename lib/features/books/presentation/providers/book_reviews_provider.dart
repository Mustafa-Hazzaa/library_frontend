
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/repositories/books_repository_provider.dart';
import '../../domain/entities/review.dart';

part 'book_reviews_provider.g.dart';

@riverpod
Future<List<Review>> bookReviews(Ref ref, int bookId) {
  final repository = ref.watch(booksRepositoryProvider);

  return repository.getReviewsByBookId(bookId);
}
