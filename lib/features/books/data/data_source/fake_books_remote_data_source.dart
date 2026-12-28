import 'package:dio/dio.dart';

import '../../domain/entities/books_filters.dart';
import '../models/book_model.dart';
import '../models/books_response_model.dart';
import '../models/review_model.dart';
import 'books_remote_data_source.dart';

class FakeBooksRemoteDataSource extends BooksRemoteDataSource {
  FakeBooksRemoteDataSource({
    required Dio dio,
    this.delay = const Duration(milliseconds: 600),
    this.perPage = 5,
  }) : super(dio: dio);

  final Duration delay;
  final int perPage;

  // Pretend these are the current user's favorites.
  final Set<int> _favoriteIds = {1, 4, 7};

  final List<BookModel> _books = const [
    BookModel(
      id: 1,
      title: 'Clean Architecture',
      description: 'A guide to building maintainable software structures.',
      available: true,
      publicationYear: 2017,
      averageRating: '4.6',
      genre: 'Technology',
      author: 'Robert C. Martin',
    ),
    BookModel(
      id: 2,
      title: 'The Alchemist',
      description: 'A shepherd travels to Egypt in search of treasure.',
      available: true,
      publicationYear: 1988,
      averageRating: '4.4',
      genre: 'Fiction',
      author: 'Paulo Coelho',
    ),
    BookModel(
      id: 3,
      title: 'Sapiens',
      description: 'A brief history of humankind.',
      available: false,
      publicationYear: 2011,
      averageRating: '4.5',
      genre: 'History',
      author: 'Yuval Noah Harari',
    ),
    BookModel(
      id: 4,
      title: 'Atomic Habits',
      description: 'Small changes that lead to remarkable results.',
      available: true,
      publicationYear: 2018,
      averageRating: '4.7',
      genre: 'Self-help',
      author: 'James Clear',
    ),
    BookModel(
      id: 5,
      title: 'The Pragmatic Programmer',
      description: 'Practical advice for software developers.',
      available: true,
      publicationYear: 1999,
      averageRating: '4.3',
      genre: 'Technology',
      author: 'Andrew Hunt',
    ),
    BookModel(
      id: 6,
      title: 'Dune',
      description: 'Politics and prophecy on the desert planet Arrakis.',
      available: false,
      publicationYear: 1965,
      averageRating: '4.2',
      genre: 'Science Fiction',
      author: 'Frank Herbert',
    ),
    BookModel(
      id: 7,
      title: 'Cities of Salt',
      description: 'A novel about oil and change in the Arabian Peninsula.',
      available: true,
      publicationYear: 1984,
      averageRating: '3.9',
      genre: 'Fiction',
      author: 'Abdul Rahman Munif',
    ),
    BookModel(
      id: 8,
      title: 'Introduction to Algorithms',
      description: 'The standard textbook on algorithms.',
      available: true,
      publicationYear: 2009,
      averageRating: '4.5',
      genre: 'Technology',
      author: 'Thomas H. Cormen',
    ),
    BookModel(
      id: 9,
      title: 'A Short History of Nearly Everything',
      description: 'Science explained for curious readers.',
      available: true,
      publicationYear: 2003,
      averageRating: '4.1',
      genre: 'Science',
      author: 'Bill Bryson',
    ),
    BookModel(
      id: 10,
      title: 'Thinking, Fast and Slow',
      description: 'How two systems drive the way we think.',
      available: true,
      publicationYear: 2011,
      averageRating: '4.2',
      genre: 'Psychology',
      author: 'Daniel Kahneman',
    ),
    BookModel(
      id: 11,
      title: 'The Little Prince',
      description: 'A pilot meets a young prince from another planet.',
      available: true,
      publicationYear: 1943,
      averageRating: '4.8',
      genre: 'Fiction',
      author: 'Antoine de Saint-Exupery',
      coverImageUrl: null,
    ),
  ];

  final List<ReviewModel> _reviews = [
    ReviewModel(
      id: 1,
      bookId: 1,
      userId: 10,
      userName: 'Lina Haddad',
      rating: 5,
      comment: 'Excellent book, very clear explanations.',
      createdAt: DateTime(2026, 12, 10),
      userAvatar: 5
    ),
    ReviewModel(
      id: 2,
      bookId: 1,
      userId: 11,
      userName: 'Omar Khaled',
      rating: 4,
      comment: 'Good, but a bit long in the middle.',
      createdAt: DateTime(2026, 12, 12),
      userAvatar: 1
    ),
    ReviewModel(
      id: 3,
      bookId: 1,
      userId: 12,
      userName: 'Sara Nasser',
      rating: 3,
      comment: null,
      createdAt: null,
      userAvatar: 0
    ),
    ReviewModel(
      id: 4,
      bookId: 2,
      userId: 10,
      userName: 'Lina Haddad',
      rating: 5,
      comment: 'A classic. I read it twice.',
      createdAt: DateTime(2026, 12, 14),
      userAvatar: 0
    ),
  ];

  @override
  Future<BooksResponseModel> getBooks({
    int page = 1,
    String? search,
    BooksFilters filters = const BooksFilters(),
  }) async {
    await Future.delayed(delay);

    Iterable<BookModel> result = _books;

    if (search != null && search.trim().isNotEmpty) {
      final q = search.trim().toLowerCase();
      result = result.where(
        (b) =>
            b.title.toLowerCase().contains(q) ||
            b.author.toLowerCase().contains(q),
      );
    }

    if (filters.genres.isNotEmpty) {
      final genres = filters.genres.map((g) => g.toLowerCase()).toSet();
      result = result.where((b) => genres.contains(b.genre.toLowerCase()));
    }

    if (filters.favoritesOnly) {
      result = result.where((b) => _favoriteIds.contains(b.id));
    }

    if (filters.minRating > 0) {
      result = result.where(
        (b) => double.parse(b.averageRating) >= filters.minRating,
      );
    }

    final filtered = result.toList();
    final total = filtered.length;
    final lastPage = total == 0 ? 1 : (total / perPage).ceil();
    final current = page.clamp(1, lastPage);

    final start = (current - 1) * perPage;
    final end = (start + perPage).clamp(0, total);
    final items = start < total ? filtered.sublist(start, end) : <BookModel>[];

    const base = 'https://fake.api/books';

    return BooksResponseModel(
      data: items,
      links: BooksPaginationLinksModel(
        first: '$base?page=1',
        last: '$base?page=$lastPage',
        prev: current > 1 ? '$base?page=${current - 1}' : null,
        next: current < lastPage ? '$base?page=${current + 1}' : null,
      ),
      meta: BooksPaginationMetaModel(
        currentPage: current,
        from: items.isEmpty ? null : start + 1,
        lastPage: lastPage,
        path: base,
        perPage: perPage,
        to: items.isEmpty ? null : end,
        total: total,
      ),
    );
  }

  @override
  Future<BookModel> getBookById(int id) async {
    await Future.delayed(delay);

    return _books.firstWhere(
      (b) => b.id == id,
      orElse: () => throw DioException(
        requestOptions: RequestOptions(path: '/books/$id'),
        response: Response(
          requestOptions: RequestOptions(path: '/books/$id'),
          statusCode: 404,
        ),
        type: DioExceptionType.badResponse,
      ),
    );
  }

  @override
  Future<List<ReviewModel>> getReviewsByBookId(int bookId) async {
    await Future.delayed(delay);
    return _reviews.where((r) => r.bookId == bookId).toList();
  }
}