import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/l10n.dart';
import '../../domain/entities/app_notification.dart';
import '../providers/notifications_notifier.dart';
import '../widgets/empty_notifications.dart';
import '../widgets/notification_card.dart';
import '../widgets/notifications_filter.dart';

class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({super.key});

  @override
  ConsumerState<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen> {
  NotificationFilter _filter = NotificationFilter.all;

  List<AppNotification> _apply(
    List<AppNotification> items,
    NotificationFilter filter,
  ) {
    return items.where((n) {
      return switch (filter) {
        NotificationFilter.all => true,
        NotificationFilter.unread => !n.isRead,
        NotificationFilter.read => n.isRead,
      };
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(notificationsProvider);
    final notifier = ref.read(notificationsProvider.notifier);
    final hasUnread = async.asData?.value.any((n) => !n.isRead) ?? false;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          context.l10n.notifications,
          style: Theme.of(context).textTheme.titleLarge,
        ),
        actions: [
          IconButton(
            tooltip: context.l10n.markAllAsRead,
            icon: const Icon(Icons.done_all_rounded),
            onPressed: hasUnread ? notifier.markAllAsRead : null,
          ),
        ],
      ),
      body: SafeArea(
        child: async.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (_, _) => Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(context.l10n.notificationsError),
                TextButton(
                  onPressed: () => ref.invalidate(notificationsProvider),
                  child: Text(context.l10n.retry),
                ),
              ],
            ),
          ),
          data: (items) {
            final filtered = _apply(items, _filter);

            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
                  child: NotificationsFilter(
                    selected: _filter,
                    counts: {
                      for (final f in NotificationFilter.values)
                        f: _apply(items, f).length,
                    },
                    onChanged: (value) => setState(() => _filter = value),
                  ),
                ),
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: () {
                      ref.invalidate(unreadCountProvider);
                      return ref.refresh(notificationsProvider.future);
                    },
                    child: filtered.isEmpty
                        ? const CustomScrollView(
                            physics: AlwaysScrollableScrollPhysics(),
                            slivers: [
                              SliverFillRemaining(
                                child: EmptyNotifications(),
                              ),
                            ],
                          )
                        : ListView.separated(
                            physics: const AlwaysScrollableScrollPhysics(),
                            padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                            itemCount: filtered.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 12),
                            itemBuilder: (context, index) {
                              final item = filtered[index];
                              return NotificationCard(
                                key: ValueKey(item.id),
                                notification: item,
                                onTap: () => notifier.markAsRead(item.id),
                              );
                            },
                          ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
