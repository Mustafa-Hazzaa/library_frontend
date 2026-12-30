import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/support_message.dart';
import 'support_state.dart';

part 'admin_support_state.freezed.dart';

@freezed
abstract class AdminSupportState with _$AdminSupportState {
  const factory AdminSupportState({
    required List<SupportMessage> messages,
    @Default(<PendingMessage>[]) List<PendingMessage> pending,
  }) = _AdminSupportState;
}