import 'package:library_frontend/l10n/app_localizations.dart';
import 'error_code.dart';

class AppError {
  const AppError(this.code, [this.message]);
  const AppError.code(this.code) : message = null;
  const AppError.message(this.message) : code = ErrorCode.unknown;

  final ErrorCode code;
  final String? message;

  static final _arabic = RegExp(r'[\u0600-\u06FF]');

  String resolve(AppLocalizations l10n) {
    final text = message;
    // The backend can answer in English while the app is in Arabic.
    if (text != null &&
        (l10n.localeName != 'ar' || _arabic.hasMatch(text))) {
      return text;
    }
    return switch (code) {
        ErrorCode.network => l10n.errorNetwork,
        ErrorCode.server => l10n.errorServer,
        ErrorCode.unauthorized => l10n.errorUnauthorized,
        ErrorCode.notFound => l10n.errorNotFound,
        ErrorCode.tooManyRequests => l10n.errorTooManyRequests,
        ErrorCode.unknown => l10n.authErrorGeneric,
        ErrorCode.invalidCredentials => l10n.authErrorInvalidCredentials,
        ErrorCode.enterName => l10n.authErrorEnterName,
        ErrorCode.invalidEmail => l10n.authErrorInvalidEmail,
        ErrorCode.weakPassword => l10n.authErrorWeakPassword,
        ErrorCode.enterAllDigits => l10n.authErrorEnterDigits,
        ErrorCode.passwordMismatch => l10n.authErrorMismatch,
        ErrorCode.missingPhoneNumber => l10n.missingPhoneNumber,
        ErrorCode.invalidPhoneNumber => l10n.invalidPhoneNumber,
        ErrorCode.invalidBirthDate => l10n.authInvalidBirthDate,
        ErrorCode.wrongCode => l10n.wrongCode,
        ErrorCode.codeExpired => l10n.codeExpired,
        ErrorCode.phoneRejected => l10n.errorPhoneRejected,
        ErrorCode.emailRejected => l10n.errorEmailRejected,
        ErrorCode.invalidData => l10n.errorInvalidData,
        ErrorCode.accountNotFound => l10n.errorAccountNotFound,
        ErrorCode.alreadyReviewed => l10n.errorAlreadyReviewed,
      };
  }
}
