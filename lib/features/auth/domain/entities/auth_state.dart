import '../../../../core/constants/enums.dart';
import 'auth_types.dart';
import 'user.dart';

class AuthState {
  final AuthStatus status;
  final User? user;

  const AuthState({
    required this.status,
    this.user,
  });

  bool get isAuthenticated =>
      status == AuthStatus.authenticated;

  bool get isAdmin =>
      user?.role == MemberType.admin;
}