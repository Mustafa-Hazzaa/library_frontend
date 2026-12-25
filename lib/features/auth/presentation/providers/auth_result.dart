import '../../../../core/constants/enums.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../domain/entities/user.dart';

/// An error that can be shown in the user's language.
class AuthError {
  const AuthError.code(AuthErrorCode this.code) : message = null;
  const AuthError.message(this.message) : code = null;

  final AuthErrorCode? code;
  final String? message;

  String resolve(AppLocalizations l10n) => switch (code) {
    AuthErrorCode.invalidCredentials => l10n.authErrorInvalidCredentials,
    AuthErrorCode.enterName => l10n.authErrorEnterName,
    AuthErrorCode.invalidEmail => l10n.authErrorInvalidEmail,
    AuthErrorCode.weakPassword => l10n.authErrorWeakPassword,
    AuthErrorCode.enterAllDigits => l10n.authErrorEnterDigits,
    AuthErrorCode.passwordMismatch => l10n.authErrorMismatch,
    AuthErrorCode.missingPhoneNumber => l10n.missingPhoneNumber,
    AuthErrorCode.invalidPhoneNumber => l10n.invalidPhoneNumber,
    AuthErrorCode.invalidBirthDate => l10n.authInvalidBirthDate,
    AuthErrorCode.wrongCode => l10n.wrongCode,
    AuthErrorCode.codeExpired => l10n.codeExpired,
    
    null => message ?? l10n.authErrorGeneric,
  };
}

/// Result of a log in: either an error or a session.
class AuthResult {
  const AuthResult({this.user, this.error});

  final User? user;
  final AuthError? error;
}
