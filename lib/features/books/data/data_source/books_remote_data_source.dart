import 'package:dio/dio.dart';

import '../../domain/entities/books_filters.dart';
import '../models/book_model.dart';
import '../models/books_response_model.dart';
import '../models/genre_model.dart';
import '../models/review_model.dart';

class BooksRemoteDataSource {
  BooksRemoteDataSource({required this._dio});

  final Dio _dio;

  Future<BooksResponseModel> getBooks({
    int page = 1,
    String? search,
    BooksFilters filters = const BooksFilters(),
  }) async {
    final result = await _dio.get(
      '/books',
      queryParameters: {
        'page': page,
        if (search != null && search.isNotEmpty) 'search': search,
        if (filters.genres.isNotEmpty) 'genres': filters.genres.join(','),
        if (filters.favoritesOnly) 'favorites': true,
        if (filters.minRating > 0) 'min_rating': filters.minRating,
      },
    );

    return BooksResponseModel.fromJson(result.data);
  }

  Future<BookModel> getBookById(int id) async {
    final result = await _dio.get('/books/$id');

    return BookModel.fromJson(result.data);
  }

  Future<List<ReviewModel>> getReviewsByBookId(int bookId) async {
    final response = await _dio.get('/books/$bookId/reviews');

    final reviews = response.data as List<dynamic>;

    return reviews
        .map((json) => ReviewModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<void> createReview({
    required int bookId,
    required int rating,
    required String comment,
  }) async {
    await _dio.post(
      '/books/$bookId/reviews',
      data: {'rating': rating, 'comment': comment},
    );
  }

  Future<List<BookModel>> getBookRecommendations(int bookId) async {
    final response = await _dio.get('/books/$bookId/recommendations');

    final books = response.data['data'] as List<dynamic>;

    return books
        .map((json) => BookModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<List<GenreModel>> getGenres() async {
    final response = await _dio.get('/genres');

    final genres = response.data as List<dynamic>;

    return genres
        .map((json) => GenreModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
