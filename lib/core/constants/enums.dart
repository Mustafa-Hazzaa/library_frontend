import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';

enum BillStatus { pending, cancelled, approved, rejected, failed, completed, active }
extension BillStatusX on BillStatus {
  Color get color => switch (this) {
        BillStatus.pending => const Color(0xFFE08A00),
        BillStatus.cancelled => const Color(0xFF6B7280),
        BillStatus.approved => const Color(0xFF2E9E4F),
        BillStatus.rejected => const Color(0xFFC62828),
        BillStatus.failed => const Color(0xFFE65100),
        BillStatus.completed => const Color(0xFF1565C0),
        BillStatus.active => const Color(0xFF00897B),
      };
String label(AppLocalizations l10n) => switch (this) {
        BillStatus.pending => l10n.stampPending,
        BillStatus.cancelled => l10n.stampCancelled,
        BillStatus.approved => l10n.stampApproved,
        BillStatus.rejected => l10n.stampRejected,
        BillStatus.failed => l10n.stampFailed,
        BillStatus.completed => l10n.stampCompleted,
        BillStatus.active => l10n.stampActive,
      };
}