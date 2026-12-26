import 'package:library_frontend/features/books/domain/entities/author.dart';
import 'package:library_frontend/features/books/domain/entities/bookInput.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/repositories/books_repository_provider.dart';


part 'book_form_providers.g.dart';

@riverpod
Future<List<Author>> authors(Ref ref) {
  return ref.watch(booksRepositoryProvider).getAuthors();
}

@riverpod
Future<BookInput> bookForEdit(Ref ref, int id) {
  return ref.watch(booksRepositoryProvider).getBookForEdit(id);
}