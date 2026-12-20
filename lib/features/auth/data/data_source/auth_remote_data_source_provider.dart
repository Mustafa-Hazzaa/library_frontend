// data/data_source/auth_remote_data_source_provider.dart
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/network/dio_provider.dart';
import 'auth_remote_data_source.dart';

part 'auth_remote_data_source_provider.g.dart';

@Riverpod(keepAlive: true)
AuthRemoteDataSource authRemoteDataSource(Ref ref) {
  return AuthRemoteDataSource(dio: ref.watch(dioProvider));
}