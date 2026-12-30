import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/l10n.dart';
import '../../domain/entities/support_message.dart';
import '../providers/support_controller.dart';
import '../widgets/message_bubble.dart';

class SupportScreen extends ConsumerStatefulWidget {
  const SupportScreen({super.key});

  @override
  ConsumerState<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends ConsumerState<SupportScreen> {
  final _messageController = TextEditingController();
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;
    _messageController.clear();
    ref.read(supportControllerProvider.notifier).sendMessage(text);
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(supportControllerProvider, (previous, next) {
      final before = previous?.value;
      final after = next.value;
      if (after == null) return;
      // Only new messages scroll down, not older pages added at the top.
      if (after.messages.lastOrNull?.id != before?.messages.lastOrNull?.id ||
          after.pending.length > (before?.pending.length ?? 0)) {
        _scrollToBottom();
      }
    });

    final support = ref.watch(supportControllerProvider);
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.support),
        actions: [
          IconButton(
            onPressed: () async {
              try {
                await ref
                    .read(supportControllerProvider.notifier)
                    .refreshMessages();
              } catch (e) {
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(context.l10n.failedToRefreshMessages)),
                );
              }
            },
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: support.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(
          child: FilledButton(
            onPressed: () => ref.invalidate(supportControllerProvider),
            child: Text(context.l10n.retry),
          ),
        ),
        data: (data) => SafeArea(
          child: Column(
            children: [
              Expanded(
                child: data.messages.isEmpty && data.pending.isEmpty
                    ? Center(
                        child: Text(context.l10n.startConversationWithSupport),
                      )
                    : ListView.builder(
                        controller: _scrollController,
                        reverse: true,
                        padding: const EdgeInsets.all(16),
                        itemCount: data.messages.length + data.pending.length,
                        itemBuilder: (context, reversedIndex) {
                          final count =
                              data.messages.length + data.pending.length;
                          // Building the oldest item means we reached the top.
                          if (reversedIndex == count - 1) {
                            ref.read(supportControllerProvider.notifier).loadOlder();
                          }
                          final index = count - 1 - reversedIndex;
                          if (index < data.messages.length) {
                            final message = data.messages[index];
                            return MessageBubble(
                              message: message,
                              isMine:
                                  message.senderId == data.conversation.userId,
                            );
                          }
                          final item =
                              data.pending[index - data.messages.length];
                          return MessageBubble(
                            message: SupportMessage(
                              id: -1 - item.localId,
                              conversationId: data.conversation.id,
                              senderId: data.conversation.userId,
                              message: item.text,
                              isRead: false,
                            ),
                            isMine: true,
                            status: item.failed
                                ? MessageStatus.failed
                                : MessageStatus.sending,
                            onRetry: () => ref
                                .read(supportControllerProvider.notifier)
                                .retry(item),
                          );
                        },
                      ),
              ),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _messageController,
                        maxLength: 2000,
                        minLines: 1,
                        maxLines: 4,
                        decoration: InputDecoration(
                          hintText: context.l10n.writeMessage,
                          filled: true,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(24),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton.filled(
                      onPressed: _sendMessage,
                      icon: const Icon(Icons.send_rounded),
                      style: IconButton.styleFrom(
                        backgroundColor: scheme.primary,
                        foregroundColor: scheme.onPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
