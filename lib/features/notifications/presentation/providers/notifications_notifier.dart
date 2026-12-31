import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../profile/presentation/widgets/language_selector.dart';
import '../../data/repositories/notifications_repository_provider.dart';
import '../../domain/entities/app_notification.dart';

part 'notifications_notifier.g.dart';

@riverpod
Future<int> unreadCount(Ref ref) {
  return ref.watch(notificationsRepositoryProvider).getUnreadCount();
}

@riverpod
class NotificationsNotifier extends _$NotificationsNotifier {
  @override
  Future<List<AppNotification>> build() {
    ref.watch(localeProvider);
    return ref.watch(notificationsRepositoryProvider).getNotifications();
  }

  Future<void> markAsRead(String id) => _markRead(
    (n) => n.id == id,
    () => ref.read(notificationsRepositoryProvider).markAsRead(id),
  );

  Future<void> markAllAsRead() => _markRead(
    (_) => true,
    () => ref.read(notificationsRepositoryProvider).markAllAsRead(),
  );

  Future<void> _markRead(
    bool Function(AppNotification) matches,
    Future<void> Function() request,
  ) async {
    final current = state.asData?.value;
    if (current == null) return;

    state = AsyncData([
      for (final n in current) matches(n) ? n.copyWith(isRead: true) : n,
    ]);

    final link = ref.keepAlive();

    try {
      await request();
    } catch (_) {
      ref.invalidateSelf();
    } finally {
      ref.invalidate(unreadCountProvider);
      link.close();
    }
  }
}
