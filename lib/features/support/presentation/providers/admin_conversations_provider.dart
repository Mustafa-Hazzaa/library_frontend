import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/repositories/support_repository_provider.dart';
import '../../domain/entities/support_conversation.dart';

part 'admin_conversations_provider.g.dart';

@riverpod
class AdminConversations extends _$AdminConversations {
  int _page = 1;
  int _lastPage = 1;
  bool _loadingMore = false;

  @override
  Future<List<SupportConversation>> build() async {
    final result = await ref
        .watch(supportRepositoryProvider)
        .getAdminConversations();
    _page = result.currentPage;
    _lastPage = result.lastPage;
    return result.items;
  }

  Future<void> loadMore() async {
    if (state.isLoading || _loadingMore || _page >= _lastPage) return;
    _loadingMore = true;
    try {
      final result = await ref
          .read(supportRepositoryProvider)
          .getAdminConversations(page: _page + 1);
      final current = ref.mounted && !state.isLoading ? state.value : null;
      if (current == null) return;
      _page = result.currentPage;
      _lastPage = result.lastPage;
      final ids = current.map((c) => c.id).toSet();
      state = AsyncData([
        ...current,
        ...result.items.where((c) => !ids.contains(c.id)),
      ]);
    } catch (e) {
      debugPrint('Load more conversations failed: $e');
    } finally {
      _loadingMore = false;
    }
  }
}
