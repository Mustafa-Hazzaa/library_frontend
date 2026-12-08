
import 'package:dio/dio.dart';

import '../models/book_model.dart';
import '../models/books_response_model.dart';

class BooksRemoteDataSource {
  BooksRemoteDataSource({required this._dio});

  final Dio _dio;

  Future<BooksResponseModel> getBooks({
    int page = 1,
    String? search,
    String? genre,
  }) async {
    final result = await _dio.get(
      '/books',
      queryParameters: {
        'page': page,
        'search': search,
        'genre': genre,
      },
    );

    return BooksResponseModel.fromJson(result.data);
  }

  Future<BookModel> getBookById(int id) async {
    final result = await _dio.get('/books/$id');

    return BookModel.fromJson(result.data);
  }
}
