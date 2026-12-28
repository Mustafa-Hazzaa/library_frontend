import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/network/dio_provider.dart';
import '../../domain/repositories/support_repository.dart';
import '../data_source/support_remote_data_source.dart';
import 'support_repository_impl.dart';

part 'support_repository_provider.g.dart';

@riverpod
SupportRemoteDataSource supportRemoteDataSource(Ref ref) {
  return SupportRemoteDataSource(
    dio: ref.watch(dioProvider),
  );
}

@riverpod
SupportRepository supportRepository(Ref ref) {
  return SupportRepositoryImpl(
    remoteDataSource: ref.watch(supportRemoteDataSourceProvider),
  );
}