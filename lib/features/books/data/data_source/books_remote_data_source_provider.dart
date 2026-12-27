import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/network/dio_provider.dart';
import 'books_remote_data_source.dart';
import 'fake_books_remote_data_source.dart';

part 'books_remote_data_source_provider.g.dart';
const useFake = false;
@riverpod
BooksRemoteDataSource booksRemoteDataSource(Ref ref) {
  final dio = ref.watch(dioProvider);
  if (useFake) {
    return BooksRemoteDataSource(dio: dio);
  }
  return FakeBooksRemoteDataSource(dio: dio);
}