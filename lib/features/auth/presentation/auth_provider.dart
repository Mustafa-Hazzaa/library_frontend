import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_provider.g.dart';

enum AuthStatus { unknown, authenticated, unauthenticated }

class AuthState {
  final AuthStatus status;
  final String? role;

  const AuthState(this.status, [this.role]);
}

@riverpod
class AuthNotifier extends _$AuthNotifier {
  @override
  AuthState build() {
    Future.microtask(_restoreSession);
    return const AuthState(AuthStatus.unknown);
  }

  Future<void> _restoreSession() async {
    final hasValidToken = _hasValidToken;

    state = hasValidToken
        ? const AuthState(AuthStatus.authenticated, 'user')
        : const AuthState(AuthStatus.unauthenticated);
  }

  bool get _hasValidToken => true;

  Future<void> login(String email, String password) async {
    state = const AuthState(AuthStatus.authenticated, 'user');
  }

  Future<void> logout() async {
    state = const AuthState(AuthStatus.unauthenticated);
  }
}