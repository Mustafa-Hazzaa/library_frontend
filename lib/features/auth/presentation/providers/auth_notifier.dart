import 'package:flutter/foundation.dart';

import '../../../../core/errors/app_exception.dart';

import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/constants/enums.dart';
import '../../../../core/notifications/notification_provider.dart';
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
    unawaited(_registerDevice());
  }

  Future<void> endSession() async {
    final storage = ref.read(tokenStorageProvider);
    final token = await storage.read();

    final notifications = ref.read(notificationServiceProvider);

    try {
      await notifications.unregisterDevice();
    } catch (e) {
      debugPrint('Device unregister failed: $e');
    }

    await storage.clear();

    state = const AuthState(status: AuthStatus.unauthenticated);

    if (token != null) {
      unawaited(
        ref.read(authRepositoryProvider).signOut(token).catchError((_) {}),
      );
    }
  }

  Future<void> _registerDevice() async {
    try {
      await ref.read(notificationServiceProvider).registerDevice();
    } catch (e) {
      debugPrint('Device registration failed: $e');
    }
  }
}
