import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/support_realtime.dart';
import '../../data/repositories/support_repository_provider.dart';
import '../../domain/entities/support_message.dart';
import 'admin_support_state.dart';
import 'support_state.dart';

part 'admin_support_controller.g.dart';

@riverpod
class AdminSupportController extends _$AdminSupportController {
  int _nextLocalId = 0;

  @override
  Future<AdminSupportState> build(int conversationId, int userId) async {
    final repository = ref.watch(supportRepositoryProvider);
    final early = <SupportMessage>[];

    listenToSupport(ref, userId, (message) {
      final current = state.value;
      if (current == null) {
        early.add(message);
        return;
      }

      final isMine = message.senderId != userId;
      final match = isMine
          ? current.pending
              .where((p) => p.text == message.message)
              .firstOrNull
          : null;
      _confirm(message, match?.localId);

      if (!isMine) {
        repository.markAsRead(conversationId).ignore();
      }
    });

    ref.read(reverbProvider).onReconnected(() {
      if (ref.mounted) refreshMessages();
    });

    final history = await repository.getMessages(conversationId);
    repository.markAsRead(conversationId).ignore();

    return AdminSupportState(messages: merge(history, early));
  }

  Future<void> sendMessage(String text) async {
    final message = text.trim();
    final current = state.value;
    if (current == null || message.isEmpty || message.length > 2000) return;

    final item = PendingMessage(localId: _nextLocalId++, text: message);
    state = AsyncData(
      current.copyWith(pending: [...current.pending, item]),
    );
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
        .getMessages(conversationId);
    final latest = ref.mounted ? state.value : null;
    if (latest == null) return;
    state = AsyncData(
      latest.copyWith(messages: merge(latest.messages, messages)),
    );
  }

  Future<void> _deliver(PendingMessage item) async {
    try {
      final result = await ref
          .read(supportRepositoryProvider)
          .sendMessage(conversationId, item.text);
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