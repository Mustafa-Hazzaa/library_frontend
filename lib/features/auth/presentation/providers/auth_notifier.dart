import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/constants/enums.dart';
import '../../../../core/errors/exceptions/app_exception.dart';
import '../../../../core/storage/token_storage.dart';
import '../../data/repositories/auth_repository_provider.dart';
import '../../domain/entities/auth_state.dart';
import '../../domain/entities/user.dart';

part 'auth_notifier.g.dart';

@Riverpod(keepAlive: true)
class AuthNotifier extends _$AuthNotifier {
  @override
  @override
  AuthState build() {
    Future.microtask(restoreSession);
    return const AuthState(status: AuthStatus.unknown);
  }

  Future<void> restoreSession() async {
    state = const AuthState(status: AuthStatus.unknown);
    try {
      final token = await ref.read(tokenStorageProvider).read();

      if (token == null || token.isEmpty) {
        state = const AuthState(status: AuthStatus.unauthenticated);
        return;
      }

      final user = await ref.read(authRepositoryProvider).getCurrentUser();
      state = AuthState(status: AuthStatus.authenticated, user: user);
    } on NetworkException {
      state = const AuthState(status: AuthStatus.offline);
    } on ServerException {
      state = const AuthState(status: AuthStatus.offline);
    } catch (_) {
      state = const AuthState(status: AuthStatus.unauthenticated);
    }
  }

  void startSession(User user) {
    state = AuthState(status: AuthStatus.authenticated, user: user);
  }

  Future<void> endSession() async {
    try {
      await ref.read(authRepositoryProvider).signOut();
    } catch (_) {
    } finally {
      await ref.read(tokenStorageProvider).clear();
      state = const AuthState(status: AuthStatus.unauthenticated);
    }
  }
}
