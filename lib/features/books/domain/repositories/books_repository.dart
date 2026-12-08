import '../entities/book.dart';
import '../entities/books_page.dart';

abstract class BooksRepository {
  Future<BooksPage> getBooks({
    int page = 1,
    String? search,
    String? genre,
  });

  Future<Book> getBookById(int id);

}