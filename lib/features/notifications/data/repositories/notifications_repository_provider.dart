import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/repositories/notifications_repository.dart';
import '../data_source/notifications_remote_data_source_provider.dart';
import 'notifications_repository_impl.dart';

part 'notifications_repository_provider.g.dart';

@riverpod
NotificationsRepository notificationsRepository(Ref ref) {
  final remoteDataSource = ref.watch(notificationsRemoteDataSourceProvider);
  return NotificationsRepositoryImpl(remoteDataSource: remoteDataSource);
}
