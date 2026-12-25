import '../../../../core/constants/enums.dart';
import '../../../../core/errors/exceptions/app_exception.dart';

class AuthException extends AppException {
  AuthException(this.code) : super(message: code.name);

  final AuthErrorCode code;
}
