import '../../../../core/errors/app_error.dart';
import '../../domain/entities/user.dart';

/// Result of a log in: either an error or a session.
class AuthResult {
  const AuthResult({this.user, this.error, this.needsRegistration = false});

  final User? user;
  final AppError? error;
  final bool needsRegistration;
}
