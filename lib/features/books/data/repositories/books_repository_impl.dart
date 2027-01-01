import 'package:library_frontend/features/books/domain/entities/author.dart';
import 'package:library_frontend/features/books/domain/entities/bookInput.dart';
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
    final result = await _remoteDataSource.getReviewsByBookId(bookId);();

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
  Future<List<Author>> getAuthors() async {
    final result = await _remoteDataSource.getAuthors();

    return result.map((author) => author.toEntity()).toList();
  }

 @override
Future<List<Genre>> getGenres() async {
  final result = await _remoteDataSource.getGenres();
  return result.map((genre) => genre.toEntity()).toList();
}



  @override
  Future<Author> createAuthor(String name) async {
    final result = await _remoteDataSource.createAuthor(name);

    return result.toEntity();
  }

 @override
  Future<BookInput> getBookForEdit(int id) async {
    
    final ar = await _remoteDataSource.getBookRaw(id, language: 'ar');
    final en = await _remoteDataSource.getBookRaw(id, language: 'en');

    BookTranslation translationOf(String language, Map<String, dynamic> json) {
      return BookTranslation(
        language: language,
        title: '${json['title'] ?? ''}',
        description: '${json['description'] ?? ''}',
      );
    }

  
    final author = en['author'];
    final authorId = en['author_id'] ?? (author is Map ? author['id'] : null);
    final authorName = author is Map ? author['name'] : author;

    return BookInput(
      authorId: (authorId as num?)?.toInt(),
      authorName: authorName == null ? null : '$authorName',
      genre: '${en['genre'] ?? ''}',
      publishedYear: (en['published_year'] as num?)?.toInt(),
      totalCopies: (en['total_copies'] as num?)?.toInt(),
      availableCopies: (en['available_copies'] as num?)?.toInt(),
      translations: [translationOf('ar', ar), translationOf('en', en)],
      imageUrl: en['image_url'] as String?,
    );
  }

  @override
  Future<void> createBook(BookInput input) {
    return _remoteDataSource.createBook(input);
  }

  @override
  Future<void> deleteBook(int id) {
    return _remoteDataSource.deleteBook(id);
  }

  @override
  Future<void> deleteReview({required int reviewId, required int bookId}) {
    return _remoteDataSource.deleteReview(bookId: bookId, reviewId: reviewId);
  }

  @override
  Future<void> addToFavorites(int bookId) {
    return _remoteDataSource.addToFavorites(bookId);
  }
  @override
  Future<void> removeFromFavorites(int bookId) {
    return _remoteDataSource.removeFromFavorites(bookId);
  }

    @override
  Future<void> updateBook(int id, BookInput input) async {
    await _remoteDataSource.updateBook(id, input);

    final photo = input.imagePath;
    if (photo != null) {
      await _remoteDataSource.updateBookPhoto(id, photo);
    }
  }

}
