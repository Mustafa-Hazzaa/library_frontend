import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';

enum OrderStatus { pending, cancelled, approved, rejected, failed, completed, active }
extension BillStatusX on OrderStatus {
  Color get color => switch (this) {
        OrderStatus.pending => const Color(0xFFE08A00),
        OrderStatus.cancelled => const Color(0xFF6B7280),
        OrderStatus.approved => const Color(0xFF2E9E4F),
        OrderStatus.rejected => const Color(0xFFC62828),
        OrderStatus.failed => const Color(0xFFE65100),
        OrderStatus.completed => const Color(0xFF1565C0),
        OrderStatus.active => const Color(0xFF00897B),
      };
String label(AppLocalizations l10n) => switch (this) {
        OrderStatus.pending => l10n.stampPending,
        OrderStatus.cancelled => l10n.stampCancelled,
        OrderStatus.approved => l10n.stampApproved,
        OrderStatus.rejected => l10n.stampRejected,
        OrderStatus.failed => l10n.stampFailed,
        OrderStatus.completed => l10n.stampCompleted,
        OrderStatus.active => l10n.stampActive,
      };
}

enum ItemStatus { pending, borrowed, overdue, returned, }
extension ItemStatusX on ItemStatus {
  Color get color => switch (this) {
        ItemStatus.pending => const Color(0xFFE08A00),
        ItemStatus.borrowed => const Color(0xFF1565C0),
        ItemStatus.overdue => const Color(0xFFC62828),
        ItemStatus.returned => const Color(0xFF2E9E4F),
      };
        String label(AppLocalizations l10n) => switch (this) {
    ItemStatus.pending => l10n.itemPending,
    ItemStatus.borrowed => l10n.itemBorrowed,
    ItemStatus.overdue => l10n.itemOverdue,
    ItemStatus.returned => l10n.itemReturned,
  };
}

enum AuthErrorCode {
  invalidCredentials,
  enterName,
  invalidEmail,
  weakPassword,
  enterAllDigits,
  passwordMismatch,
  missingPhoneNumber,
  invalidPhoneNumber,
  invalidBirthDate,
  wrongCode,
  codeExpired
}

enum BookPage { cover, login, signUp, forgot, code, newPassword, done,googleCompleteProfile }
enum AuthStatus {
  unknown,
  authenticated,
  unauthenticated,
}


enum SocialProvider { google }

enum MemberType { user, admin }

enum OtpPurpose {
  register,
  google,
  resetPassword,
}
