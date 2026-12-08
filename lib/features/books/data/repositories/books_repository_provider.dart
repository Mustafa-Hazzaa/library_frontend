
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/repositories/books_repository.dart';
import '../data_source/books_remote_data_source_provider.dart';
import 'books_repository_impl.dart';

part 'books_repository_provider.g.dart';

@riverpod
BooksRepository booksRepository(Ref ref) {
  final remoteDataSource = ref.read(booksRemoteDataSourceProvider);

  return BooksRepositoryImpl(
    remoteDataSource: remoteDataSource,
  );
}
