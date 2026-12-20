import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/repositories/profile_repository.dart';
import '../data_source/profile_remote_data_source_provider.dart';
import 'profile_repository_impl.dart';

part 'profile_repository_provider.g.dart';

@riverpod
ProfileRepository profileRepository(Ref ref) {
  final remoteDataSource = ref.watch(profileRemoteDataSourceProvider);

  return ProfileRepositoryImpl(remoteDataSource: remoteDataSource);
}
