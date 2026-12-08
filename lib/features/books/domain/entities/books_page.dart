import 'book.dart';

class BooksPage {
  final List<Book> books;
  final int currentPage;
  final int lastPage;
  final int total;
  final int perPage;

  const BooksPage({
    required this.books,
    required this.currentPage,
    required this.lastPage,
    required this.total,
    required this.perPage,
  });

  bool get hasMorePages => currentPage < lastPage;
}