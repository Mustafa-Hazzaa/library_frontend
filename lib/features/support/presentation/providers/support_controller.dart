import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/support_realtime.dart';
import '../../data/repositories/support_repository_provider.dart';
import '../../domain/entities/support_message.dart';
import 'support_state.dart';

part 'support_controller.g.dart';

@riverpod
class SupportController extends _$SupportController {
  int _nextLocalId = 0;
  // Page 1 holds the newest messages; higher pages are older.
  int _page = 1;
  int _lastPage = 1;
  bool _loadingOlder = false;

  @override
  Future<SupportState> build() async {
    final repository = ref.watch(supportRepositoryProvider);
    final conversation = await repository.openConversation();
    final early = <SupportMessage>[];

    listenToSupport(ref, conversation.userId, (message) {
      final current = state.value;
      if (current == null) {
        early.add(message);
        return;
      }

      final isMine = message.senderId == conversation.userId;
      final match = isMine
          ? current.pending.where((p) => p.text == message.message).firstOrNull
          : null;
      _confirm(message, match?.localId);

      if (!isMine) {
        repository.markAsRead(conversation.id).ignore();
      }
    });

    ref.read(reverbProvider).onReconnected(() {
      if (ref.mounted) refreshMessages();
    });

    final history = await repository.getMessages(conversation.id);
    _page = history.currentPage;
    _lastPage = history.lastPage;
    repository.markAsRead(conversation.id).ignore();

    return SupportState(
      conversation: conversation,
      messages: merge(history.items, early),
    );
  }

  Future<void> sendMessage(String text) async {
    final message = text.trim();
    final current = state.value;
    if (current == null || message.isEmpty || message.length > 2000) return;

    final item = PendingMessage(localId: _nextLocalId++, text: message);
    state = AsyncData(current.copyWith(pending: [...current.pending, item]));
    await _deliver(item);
  }

  Future<void> retry(PendingMessage item) async {
    _setFailed(item.localId, false);
    await _deliver(item);
  }

  Future<void> refreshMessages() async {
    final current = state.value;
    if (current == null) return;
    final result = await ref
        .read(supportRepositoryProvider)
        .getMessages(current.conversation.id);
    final latest = ref.mounted ? state.value : null;
    if (latest == null) return;
    state = AsyncData(
      latest.copyWith(messages: merge(latest.messages, result.items)),
    );
    // shortcut: only the newest page is refetched; page until a known id if
    // reconnect gaps can exceed one page.
    _lastPage = result.lastPage;
  }

  Future<void> loadOlder() async {
    final current = state.value;
    if (current == null || _loadingOlder || _page >= _lastPage) return;
    _loadingOlder = true;
    try {
      final result = await ref
          .read(supportRepositoryProvider)
          .getMessages(current.conversation.id, page: _page + 1);
      final latest = ref.mounted ? state.value : null;
      if (latest == null) return;
      _page = result.currentPage;
      _lastPage = result.lastPage;
      state = AsyncData(
        latest.copyWith(messages: merge(latest.messages, result.items)),
      );
    } catch (e) {
      debugPrint('Load older messages failed: $e');
    } finally {
      _loadingOlder = false;
    }
  }

  Future<void> _deliver(PendingMessage item) async {
    final current = state.value;
    if (current == null) return;
    try {
      final result = await ref
          .read(supportRepositoryProvider)
          .sendMessage(current.conversation.id, item.text);
      if (ref.mounted) _confirm(result, item.localId);
    } catch (_) {
      if (ref.mounted) _setFailed(item.localId, true);
    }
  }

  void _confirm(SupportMessage message, int? localId) {
    final current = state.value;
    if (current == null) return;
    state = AsyncData(
      current.copyWith(
        messages: merge(current.messages, [message]),
        pending: current.pending.where((p) => p.localId != localId).toList(),
      ),
    );
  }

  void _setFailed(int localId, bool failed) {
    final current = state.value;
    if (current == null) return;
    state = AsyncData(
      current.copyWith(
        pending: [
          for (final p in current.pending)
            p.localId == localId ? p.copyWith(failed: failed) : p,
        ],
      ),
    );
  }
  
}
