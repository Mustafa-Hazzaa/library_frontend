import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/l10n.dart';
import '../../domain/entities/support_message.dart';
import '../providers/admin_support_controller.dart';
import '../widgets/message_bubble.dart';

class AdminSupportChatScreen extends ConsumerStatefulWidget {
  const AdminSupportChatScreen({
    super.key,
    required this.conversationId,
    required this.userId,
  });

  final int conversationId;
  final int userId;

  @override
  ConsumerState<AdminSupportChatScreen> createState() =>
      _AdminSupportChatScreenState();
}

class _AdminSupportChatScreenState
    extends ConsumerState<AdminSupportChatScreen> {
  final _messageController = TextEditingController();
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scrollController.hasClients) return;

      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  void _sendMessage() {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;
    _messageController.clear();
    ref
        .read(
          adminSupportControllerProvider(
            widget.conversationId,
            widget.userId,
          ).notifier,
        )
        .sendMessage(text);
  }

  Future<void> _refreshMessages() async {
    try {
      await ref
          .read(
            adminSupportControllerProvider(
              widget.conversationId,
              widget.userId,
            ).notifier,
          )
          .refreshMessages();
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.failedToRefreshMessages)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = adminSupportControllerProvider(
      widget.conversationId,
      widget.userId,
    );

    ref.listen(provider, (previous, next) {
      final before = previous?.value;
      final after = next.value;
      if (after == null) return;
      final oldCount =
          (before?.messages.length ?? 0) + (before?.pending.length ?? 0);
      if (after.messages.length + after.pending.length > oldCount) {
        _scrollToBottom();
      }
    });

    final support = ref.watch(provider);
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.supportUser(widget.userId)),
        actions: [
          IconButton(
            onPressed: _refreshMessages,
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: support.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) {
          debugPrint('Admin support error: $error');
          debugPrintStack(stackTrace: stackTrace);

          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(context.l10n.authErrorGeneric),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: () => ref.invalidate(provider),
                  child: Text(context.l10n.retry),
                ),
              ],
            ),
          );
        },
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
                        padding: const EdgeInsets.all(16),
                        itemCount: data.messages.length + data.pending.length,
                        itemBuilder: (context, index) {
                          if (index < data.messages.length) {
                            final message = data.messages[index];
                            return MessageBubble(
                              message: message,
                              isMine: message.senderId != widget.userId,
                            );
                          }
                          final item =
                              data.pending[index - data.messages.length];
                          return MessageBubble(
                            message: SupportMessage(
                              id: -1 - item.localId,
                              conversationId: widget.conversationId,
                              senderId: 0,
                              message: item.text,
                              isRead: false,
                            ),
                            isMine: true,
                            status: item.failed
                                ? MessageStatus.failed
                                : MessageStatus.sending,
                            onRetry: () =>
                                ref.read(provider.notifier).retry(item),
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
                          counterText: context.l10n.noMessagesYet,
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
