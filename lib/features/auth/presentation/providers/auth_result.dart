
import '../../domain/entities/user.dart';
import '../../../../core/errors/app_errors.dart';
export '../../../../core/errors/app_errors.dart'
    show AppError, AuthError, ErrorCode, AuthErrorCode;

/// Result of a log in: either an error or a session.
class AuthResult {
  const AuthResult({this.user, this.error, this.needsRegistration = false});

  final User? user;
  final AuthError? error;
  final bool needsRegistration;
}
