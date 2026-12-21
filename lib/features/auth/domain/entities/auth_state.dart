import '../../../../core/constants/enums.dart';
import 'auth_session.dart';
import 'user.dart';

class AuthState {
  final AuthStatus status;
  final AuthSession? session;

  const AuthState({
    required this.status,
    this.session,
  });

  User? get user => session?.user;

  bool get isAuthenticated =>
      status == AuthStatus.authenticated;

  bool get isAdmin => session?.isAdmin ?? false;
}