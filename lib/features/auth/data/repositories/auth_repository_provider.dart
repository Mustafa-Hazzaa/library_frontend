import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/storage/token_storage.dart';
import '../../domain/repositories/auth_repository.dart';
import '../data_source/auth_remote_data_source_provider.dart';
import 'auth_repository_impl.dart';
import 'fake_auth_repository.dart';

part 'auth_repository_provider.g.dart';
const useFake = false;

@Riverpod(keepAlive: true)
AuthRepository authRepository(Ref ref) {
  if (useFake) return FakeAuthRepository(ref.watch(tokenStorageProvider));
  return AuthRepositoryImpl(remote: ref.watch(authRemoteDataSourceProvider));
}