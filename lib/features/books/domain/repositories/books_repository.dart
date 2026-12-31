import 'package:library_frontend/features/books/domain/entities/genre.dart';
import 'package:library_frontend/features/books/domain/entities/author.dart';
import 'package:library_frontend/features/books/domain/entities/bookInput.dart';

import '../entities/book.dart';
import '../entities/books_filters.dart';
import '../entities/books_page.dart';
import '../entities/review.dart';

abstract class BooksRepository {
  Future<BooksPage> getBooks({
    int page = 1,
    String? search,
    BooksFilters filters = const BooksFilters(),
  });

  Future<Book> getBookById(int id);
  Future<List<Review>> getReviewsByBookId(int bookId);
  Future<void> createReview({
    required int bookId,
    required int rating,
    required String comment,
  });
  Future<List<Book>> getBookRecommendations(int bookId);
  Future<List<Author>> getAuthors();
  Future<List<Genre>> getGenres();
  Future<Author> createAuthor(String name);
  Future<BookInput> getBookForEdit(int id);
  Future<void> createBook(BookInput input);
  Future<void> updateBook(int id, BookInput input);
  Future<void> deleteBook(int id);
  Future<void> deleteReview({required int reviewId,required int bookId});
  Future<void> addToFavorites(int bookId);
  Future<void> removeFromFavorites(int bookId);
}
