import 'package:library_frontend/features/books/domain/entities/genre.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/repositories/books_repository_provider.dart';

part 'genres_provider.g.dart';

@Riverpod(keepAlive: true)
Future<List<Genre>> genres(Ref ref) {
  return ref.read(booksRepositoryProvider).getGenres();
}