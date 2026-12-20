

import 'package:library_frontend/features/auth/domain/entities/auth_types.dart';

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

  bool get isAdmin => role == MemberType.admin.name;
}