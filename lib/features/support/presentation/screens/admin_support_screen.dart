import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/l10n.dart';
import '../providers/admin_conversations_provider.dart';

class AdminSupportScreen extends ConsumerWidget {
  const AdminSupportScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final conversations = ref.watch(adminConversationsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.support),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              ref.invalidate(adminConversationsProvider);
            },
          ),
        ],
      ),
      body: conversations.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) {
          debugPrint('Admin support error: $error');
          debugPrintStack(stackTrace: stackTrace);

          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Error: $error'),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: () => ref.invalidate(adminConversationsProvider),
                  child: Text(context.l10n.retry),
                ),
              ],
            ),
          );
        },
        data: (items) {
          if (items.isEmpty) {
            return Center(child: Text(context.l10n.noConversationsFound));
          }

          return RefreshIndicator(
            onRefresh: () async {
              ref.invalidate(adminConversationsProvider);
            },
            child: ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16),
              itemCount: items.length,
              separatorBuilder: (_, _) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                if (index == items.length - 1) {
                  ref.read(adminConversationsProvider.notifier).loadMore();
                }
                final conversation = items[index];

                final id = conversation.id;
                final userId = conversation.userId;
                final status = conversation.status;

                return Card(
                  child: ListTile(
                    leading: const CircleAvatar(child: Icon(Icons.person)),
                    title: Text(
                      context.l10n.supportUser(
                        conversation.username ?? "Unknown User",
                      ),
                    ),
                    subtitle: Text(
                      context.l10n.supportConversation(id, status),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if ((conversation.unreadCount as num? ?? 0) > 0) ...[
                          Badge(label: Text('${conversation.unreadCount}')),
                          const SizedBox(width: 8),
                        ],
                        const Icon(Icons.chevron_right),
                      ],
                    ),
                    onTap: () async {
                      await context.push('/admin/support/$id?userId=$userId');

                      if (context.mounted) {
                        ref.invalidate(adminConversationsProvider);
                      }
                    },
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
