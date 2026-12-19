
import '../../../../core/constants/enums.dart';
import 'auth_session.dart';

class AuthState {
  final AuthStatus status;
  final AuthSession? session;

  const AuthState(this.status, [this.session]);
}