import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/constants/enums.dart';
import '../../domain/entities/auth_session.dart';
import '../../domain/entities/auth_state.dart';

part 'auth_provider.g.dart';

@riverpod
class AuthNotifier extends _$AuthNotifier {
  @override
  AuthState build() {
    Future.microtask(_restoreSession);

    return const AuthState(
      status: AuthStatus.unknown,
    );
  }

  Future<void> _restoreSession() async {
    state = const AuthState(
      status: AuthStatus.unauthenticated,
    );
  }

  void startSession(AuthSession session) {
    state = AuthState(
      status: AuthStatus.authenticated,
      session: session,
    );
  }

  Future<void> logout() async {
    state = const AuthState(
      status: AuthStatus.unauthenticated,
    );
  }
}