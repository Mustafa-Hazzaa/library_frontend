import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/constants/enums.dart';
import '../domain/entities/auth_session.dart';
import '../domain/entities/auth_state.dart';

part 'auth_provider.g.dart';

@riverpod
class AuthNotifier extends _$AuthNotifier {
  @override
  AuthState build() {
    Future.microtask(_restoreSession);

    return const AuthState(AuthStatus.unknown);
  }

  Future<void> _restoreSession() async {
    // TODO: Restore the saved session and validate the token.
    state = const AuthState(AuthStatus.unauthenticated);
  }

  void startSession(AuthSession session) {
    state = AuthState(
      AuthStatus.authenticated,
      session,
    );
  }

  Future<void> logout() async {
    state = const AuthState(AuthStatus.unauthenticated);
  }
}