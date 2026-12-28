import 'package:library_frontend/features/books/domain/entities/book.dart';

class HomeBooks {
  const HomeBooks({required this.topRated, required this.recent});
 
  final List<Book> topRated;
  final List<Book> recent;
 
  factory HomeBooks.fromBooks(List<Book> books) {
    final byRating = [...books]
      ..sort((a, b) => b.averageRating.compareTo(a.averageRating));
    final byYear = [...books]
      ..sort((a, b) => b.publicationYear.compareTo(a.publicationYear));
 
    return HomeBooks(
      topRated: byRating.take(5).toList(),
      recent: byYear.take(8).toList(),
    );
  }
}
 