
import 'package:dio/dio.dart';

import '../../domain/entities/books_filters.dart';
import '../models/book_model.dart';
import '../models/books_response_model.dart';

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

  // Future<List<String>> getGenres() async {
  //   final result = await _dio.get('/genres');

  //   return List<String>.from(result.data);
  // }
}
