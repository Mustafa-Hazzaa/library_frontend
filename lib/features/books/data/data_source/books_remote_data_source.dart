import 'package:dio/dio.dart';
import 'package:library_frontend/features/books/data/models/author_model.dart';
import 'package:library_frontend/features/books/data/models/genre_model.dart';
import 'package:library_frontend/features/books/domain/entities/bookInput.dart';

import '../../../../core/errors/error_mapper.dart';
import '../../domain/entities/books_filters.dart';
import '../models/book_model.dart';
import '../models/books_response_model.dart';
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

    return BookModel.fromJson(_asMap(result.data));
  }

  Future<List<ReviewModel>> getReviewsByBookId(int bookId) async {
    final response = await _dio.get('/books/$bookId/reviews');

    final reviews = response.data as List<dynamic>;

    return reviews
        .map((json) => ReviewModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  List<dynamic> _asList(dynamic data) {
    if (data is List) return data;
    if (data is Map && data['data'] is List) return data['data'] as List;
    return const [];
  }

  Map<String, dynamic> _asMap(dynamic data) {
    if (data is Map && data['data'] is Map) {
      return Map<String, dynamic>.from(data['data'] as Map);
    }
    return Map<String, dynamic>.from(data as Map);
  }

  Future<List<AuthorModel>> getAuthors() async {
    final result = await _dio.get('/authors');

    return _asList(result.data)
        .map((e) => AuthorModel.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();
  }

  Future<List<GenreModel>> getGenres() async {
    final result = await _dio.get('/genre');

    return _asList(result.data)
        .map((e) => GenreModel.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();
  }

  Future<AuthorModel> createAuthor(String name) async {
    final result = await _dio.post('/authors', data: {'name': name});

    final data = result.data;
    if (data is Map) {
      final map = _asMap(data);
      if (map['id'] != null) {
        return AuthorModel.fromJson({...map, 'name': map['name'] ?? name});
      }
    }

    final authors = await getAuthors();
    return authors.lastWhere((a) => a.name.trim() == name.trim());
  }

  Future<Map<String, dynamic>> getBookRaw(int id, {String? language}) async {
    final result = await _dio.get(
      '/books/$id',
      options: language == null
          ? null
          : Options(headers: {'Accept-language': language}),
    );

    return _asMap(result.data);
  }

  Future<FormData> _toFormData(BookInput input, {bool spoofPut = false}) async {
    final fields = <String, dynamic>{
      if (spoofPut) '_method': 'PUT',
      'author_id': input.authorId,
      'genre': input.genre,
      'total_copies': input.totalCopies,
      'available_copies': input.availableCopies,
      if (input.publishedYear != null) 'published_year': input.publishedYear,
    };

    for (var i = 0; i < input.translations.length; i++) {
      final t = input.translations[i];
      fields['translations[$i][language]'] = t.language;
      fields['translations[$i][title]'] = t.title;
      if (t.description.isNotEmpty) {
        fields['translations[$i][description]'] = t.description;
      }
    }

    final path = input.imagePath;
    if (path != null) {
      fields['image'] = await MultipartFile.fromFile(path);
    }

    return FormData.fromMap(fields);
  }

  Future<void> createReview({
    required int bookId,
    required int rating,
    required String comment,
  }) async {
    try {
      await _dio.post(
        '/books/$bookId/reviews',
        data: {'rating': rating, 'comment': comment},
      );
    } on DioException catch (e) {
      throw ErrorMapper.fromDioException(e);
    }
  }

  Future<List<BookModel>> getBookRecommendations(int bookId) async {
    final response = await _dio.get('/books/$bookId/recommendations');

    final books = response.data['data'] as List<dynamic>;

    return books
        .map((json) => BookModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<void> createBook(BookInput input) async {
    await _dio.post(
      '/books',
      data: await _toFormData(input),
      options: Options(contentType: 'multipart/form-data'),
    );
  }

   Future<void> updateBook(int id, BookInput input) async {
    await _dio.put(
      '/books/$id',
      data: {
        'author_id': input.authorId,
        'genre': input.genre,
        'total_copies': input.totalCopies,
        'available_copies': input.availableCopies,
        'published_year': input.publishedYear,
        'translations': [
          for (final t in input.translations)
            {
              'language': t.language,
              'title': t.title,
              if (t.description.isNotEmpty) 'description': t.description,
            },
        ],
      },
    );
  }

  Future<void> updateBookPhoto(int id, String path) async {
   
    await _dio.post(
      '/books/$id/photo',
      data: FormData.fromMap({
        '_method': 'PATCH',
        'photo': await MultipartFile.fromFile(path),
      }),
      options: Options(contentType: 'multipart/form-data'),
    );
  }

  Future<void> deleteBook(int id) async {
    await _dio.delete('/books/$id');
  }

  Future<void> deleteReview({
    required int reviewId,
    required int bookId,
  }) async {
    await _dio.delete('/books/$bookId/reviews/$reviewId');
  }

  Future<void> addToFavorites(int bookId) async {
    await _dio.post('/books/favorites/$bookId');
  }

  Future<void> removeFromFavorites(int bookId) async {
    await _dio.delete('/books/favorites/$bookId');
  }
}
