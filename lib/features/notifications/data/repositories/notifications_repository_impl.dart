import '../../domain/entities/app_notification.dart';
import '../../domain/repositories/notifications_repository.dart';
import '../data_source/notifications_remote_data_source.dart';

class NotificationsRepositoryImpl implements NotificationsRepository {
  const NotificationsRepositoryImpl({required this._remoteDataSource});
  final NotificationsRemoteDataSource _remoteDataSource;

  @override
  Future<List<AppNotification>> getNotifications() async {
    final result = await _remoteDataSource.getNotifications();

    return result.map((model) => model.toEntity()).toList();
  }

  @override
  Future<int> getUnreadCount() => _remoteDataSource.getUnreadCount();

  @override
  Future<void> markAsRead(String id) => _remoteDataSource.markAsRead(id);

  @override
  Future<void> markAllAsRead() => _remoteDataSource.markAllAsRead();
}
