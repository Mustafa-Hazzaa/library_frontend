import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/repositories/support_repository_provider.dart';
import '../../domain/entities/support_message.dart';

part 'admin_support_controller.g.dart';

class AdminSupportState {
  const AdminSupportState({
    required this.messages,
    this.isSending = false,
  });

  final List<SupportMessage> messages;
  final bool isSending;

  AdminSupportState copyWith({
    List<SupportMessage>? messages,
    bool? isSending,
  }) {
    return AdminSupportState(
      messages: messages ?? this.messages,
      isSending: isSending ?? this.isSending,
    );
  }
}

@riverpod
class AdminSupportController extends _$AdminSupportController {
  @override
  Future<AdminSupportState> build(int conversationId) async {
    final repository = ref.watch(supportRepositoryProvider);

    final messages = await repository.getMessages(
      conversationId,
    );

    await repository.markAsRead(conversationId);

    return AdminSupportState(messages: messages);
  }

  Future<void> sendMessage(String text) async {
    final message = text.trim();
    final current = state.value;

    if (message.isEmpty ||
        message.length > 2000 ||
        current == null ||
        current.isSending) {
      return;
    }

    state = AsyncData(current.copyWith(isSending: true));

    try {
      final result = await ref
          .read(supportRepositoryProvider)
          .sendMessage(conversationId, message);

      if (!ref.mounted) return;

      state = AsyncData(
        current.copyWith(
          isSending: false,
          messages: [...current.messages, result],
        ),
      );
    } catch (e) {
      if (ref.mounted) {
        state = AsyncData(current);
      }
      rethrow;
    }
  }

  Future<void> refreshMessages() async {
    final current = state.value;

    if (current == null || current.isSending) return;

    final repository = ref.read(supportRepositoryProvider);

    final messages = await repository.getMessages(
      conversationId,
    );

    if (!ref.mounted || state.value != current) return;

    state = AsyncData(current.copyWith(messages: messages));

    await repository.markAsRead(conversationId);
  }
}