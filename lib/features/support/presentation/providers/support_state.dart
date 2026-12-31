import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/support_conversation.dart';
import '../../domain/entities/support_message.dart';

part 'support_state.freezed.dart';

@freezed
abstract class SupportState with _$SupportState {
  const factory SupportState({
    required SupportConversation conversation,
    required List<SupportMessage> messages,
    @Default(<PendingMessage>[]) List<PendingMessage> pending,
  }) = _SupportState;
}

@freezed
abstract class PendingMessage with _$PendingMessage {
  const factory PendingMessage({
    required int localId,
    required String text,
    @Default(false) bool failed,
  }) = _PendingMessage;
}