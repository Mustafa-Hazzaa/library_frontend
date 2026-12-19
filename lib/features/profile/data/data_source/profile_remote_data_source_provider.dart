import 'package:library_frontend/core/network/dio_provider.dart';
import 'package:library_frontend/features/profile/data/data_source/profile_remote_data_source.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'profile_remote_data_source_provider.g.dart';

@riverpod
ProfileRemoteDataSource profileRemoteDataSource(Ref ref) {
  final dio = ref.watch(dioProvider);

  return ProfileRemoteDataSource(dio: dio);
}
