import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../domain/entities/auth_session.dart';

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
    // TODO: read the saved token and ask the API if it is still valid.
    // (It was `true` while there was no login screen. Now the book shows.)
    const hasValidToken = false;

    state = hasValidToken
        ? const AuthState(AuthStatus.authenticated, 'user')
        : const AuthState(AuthStatus.unauthenticated);
  }

  /// Called by the log in book animation (BookEnterOverlay) once the book
  /// covers the screen. The router then moves to the app.
  void startSession(AuthSession session) {
    state = AuthState(AuthStatus.authenticated, session.role);
  }

  Future<void> logout() async {
    state = const AuthState(AuthStatus.unauthenticated);
  }
}