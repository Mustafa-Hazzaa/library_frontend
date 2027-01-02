import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/network/dio_provider.dart';
import '../domain/repositories/admin_wallet_repository.dart';
import 'data_source/admin_wallet_remote_data_source.dart';
import 'repositories/admin_wallet_repository_impl.dart';

part 'admin_wallet_providers.g.dart';

@riverpod
AdminWalletRepository adminWalletRepository(Ref ref) {
  return AdminWalletRepositoryImpl(
    remoteDataSource: AdminWalletRemoteDataSource(dio: ref.watch(dioProvider)),
  );
}