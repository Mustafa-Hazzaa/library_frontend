import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/repositories/support_repository_provider.dart';
import '../../domain/entities/support_conversation.dart';

part 'admin_conversations_provider.g.dart';

@riverpod
Future<List<SupportConversation>> adminConversations(Ref ref) async {
  final repository = ref.watch(supportRepositoryProvider);

  return repository.getAdminConversations();
}