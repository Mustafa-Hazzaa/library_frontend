import 'package:library_frontend/features/books/domain/entities/genre.dart';

import '../../domain/entities/book.dart';
import '../../domain/entities/books_filters.dart';
import '../../domain/entities/books_page.dart';
import '../../domain/entities/review.dart';
import '../../domain/repositories/books_repository.dart';
import '../data_source/books_remote_data_source.dart';

class BooksRepositoryImpl implements BooksRepository {
  BooksRepositoryImpl({required this._remoteDataSource});

  final BooksRemoteDataSource _remoteDataSource;

  @override
  Future<BooksPage> getBooks({
    int page = 1,
    String? search,
    BooksFilters filters = const BooksFilters(),
  }) async {
    final result = await _remoteDataSource.getBooks(
      page: page,
      search: search,
      filters: filters,
    );

    final books = result.data.map((bookModel) => bookModel.toEntity()).toList();

    return BooksPage(
      books: books,
      currentPage: result.meta.currentPage,
      lastPage: result.meta.lastPage,
      total: result.meta.total,
      perPage: result.meta.perPage,
    );
  }

  @override
  Future<Book> getBookById(int id) async {
    final result = await _remoteDataSource.getBookById(id);

    return result.toEntity();
  }

  @override
  Future<List<Review>> getReviewsByBookId(int bookId) async {
    final result = await _remoteDataSource.getReviewsByBookId(bookId);

    return result.map((review) => review.toEntity()).toList();
  }

  @override
  Future<void> createReview({
    required int bookId,
    required int rating,
    required String comment,
  }) async {
    await _remoteDataSource.createReview(
      bookId: bookId,
      rating: rating,
      comment: comment,
    );
  }

  @override
  Future<List<Book>> getBookRecommendations(int bookId) async {
    final result = await _remoteDataSource.getBookRecommendations(bookId);

    return result.map((book) => book.toEntity()).toList();
  }

  @override
  Future<List<Genre>> getGenres() async {
    final models = await _remoteDataSource.getGenres();

    return models.map((model) => model.toEntity()).toList();
  }
}
