import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/support_realtime.dart';
import '../../data/repositories/support_repository_provider.dart';
import '../../domain/entities/support_message.dart';
import 'support_state.dart';

part 'support_controller.g.dart';

@riverpod
class SupportController extends _$SupportController {
  int _nextLocalId = 0;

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
    repository.markAsRead(conversation.id).ignore();

    return SupportState(
      conversation: conversation,
      messages: merge(history, early),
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
    final messages = await ref
        .read(supportRepositoryProvider)
        .getMessages(current.conversation.id);
    final latest = ref.mounted ? state.value : null;
    if (latest == null) return;
    state = AsyncData(
      latest.copyWith(messages: merge(latest.messages, messages)),
    );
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
