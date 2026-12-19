

import 'user.dart';

class AuthSession {
  const AuthSession({
    required this.role,
    required this.user,
    this.token,
  });

  final String role;
  final String? token;
  final User user;
}