import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/repositories/support_repository_provider.dart';
import '../../domain/entities/support_conversation.dart';
import '../../domain/entities/support_message.dart';

part 'support_controller.g.dart';

class SupportState {
  const SupportState({
    required this.conversation,
    required this.messages,
    this.isSending = false,
  });

  final SupportConversation conversation;
  final List<SupportMessage> messages;
  final bool isSending;

  SupportState copyWith({
    List<SupportMessage>? messages,
    bool? isSending,
  }) {
    return SupportState(
      conversation: conversation,
      messages: messages ?? this.messages,
      isSending: isSending ?? this.isSending,
    );
  }
}

@riverpod
class SupportController extends _$SupportController {
  @override
  Future<SupportState> build() async {
    final repository = ref.watch(supportRepositoryProvider);

    final conversation = await repository.openConversation();

    final messages = await repository.getMessages(
      conversation.id,
    );

    await repository.markAsRead(conversation.id);

    return SupportState(
      conversation: conversation,
      messages: messages,
    );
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
          .sendMessage(current.conversation.id, message);

      state = AsyncData(
        current.copyWith(
          isSending: false,
          messages: [...current.messages, result],
        ),
      );
    } catch (e) {
      state = AsyncData(current);
      rethrow;
    }
  }

  Future<void> refreshMessages() async {
    final current = state.value;

    if (current == null || current.isSending) return;

    final repository = ref.read(supportRepositoryProvider);

    final messages = await repository.getMessages(
      current.conversation.id,
    );

    if (!ref.mounted || state.value != current) return;

    state = AsyncData(current.copyWith(messages: messages));

    await repository.markAsRead(current.conversation.id);
  }
}