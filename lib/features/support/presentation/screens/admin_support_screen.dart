import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/network/dio_provider.dart';

final adminConversationsProvider = FutureProvider.autoDispose<List<dynamic>>((
  ref,
) async {
  final dio = ref.watch(dioProvider);

  final response = await dio.get('/support/conversations');

  return response.data['data'] as List<dynamic>;
});

class AdminSupportScreen extends ConsumerWidget {
  const AdminSupportScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final conversations = ref.watch(adminConversationsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Support Conversations'),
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
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        },
        data: (items) {
          if (items.isEmpty) {
            return const Center(child: Text('No conversations yet'));
          }

          return RefreshIndicator(
            onRefresh: () async {
              await ref.refresh(adminConversationsProvider.future);
            },
            child: ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16),
              itemCount: items.length,
              separatorBuilder: (_, _) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final conversation = items[index];

                final id = conversation['id'];
                final userId = conversation['user_id'];
                final status = conversation['status'];

                return Card(
                  child: ListTile(
                    leading: const CircleAvatar(child: Icon(Icons.person)),
                    title: Text('User #$userId'),
                    subtitle: Text('Conversation #$id • $status'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      context.push('/admin/support/$id?userId=$userId');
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
