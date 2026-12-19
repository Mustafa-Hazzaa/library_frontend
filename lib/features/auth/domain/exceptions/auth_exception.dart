import '../../../../core/errors/exceptions/app_exception.dart';
import '../entities/auth_types.dart';

class AuthException extends AppException {
  AuthException(this.code) : super(message: code.name);

  final AuthErrorCode code;
}
