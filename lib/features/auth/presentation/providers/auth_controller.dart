import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/constants/enums.dart';
import '../../../../core/errors/exceptions/app_exception.dart';
import '../../../../core/storage/token_storage.dart';
import '../../data/repositories/auth_repository_provider.dart';
import '../../domain/entities/user.dart';
import '../../domain/exceptions/auth_exception.dart';
import '../../domain/repositories/auth_repository.dart';
import 'auth_notifier.dart';
import 'auth_result.dart';

part 'auth_controller.g.dart';

@Riverpod(keepAlive: true)
class AuthController extends _$AuthController {
  @override
  bool build() => false; // true while a request is running

  String? _registeredPhoneNumber;
  String? _resetToken;
  bool _resetting = false;

  String? get registeredPhoneNumber => _registeredPhoneNumber;
  bool get isResetting => _resetting;

  Future<AuthResult> _run(
    Future<User?> Function(AuthRepository repository) job,
  ) async {
    state = true;
    try {
      final user = await job(ref.read(authRepositoryProvider));
      return AuthResult(user: user);
    } on AuthException catch (e) {
      return AuthResult(error: AuthError.code(e.code));
    } on AppException catch (e) {
      return AuthResult(error: AuthError.message(e.message));
    } catch (e, s) {
      debugPrint('AUTH ERROR: $e\n$s');
      return const AuthResult(error: AuthError.message(null));
    } finally {
      state = false;
    }
  }

  Future<User> _startSession(
    AuthRepository r,
    String token, {
    bool animate = false,
  }) async {
    final storage = ref.read(tokenStorageProvider);
    await storage.save(token);
    try {
      final user = await r.getCurrentUser();
      // with animation, the overlay starts the session behind the cover
      if (!animate || user.needsSetup) {
        ref.read(authProvider.notifier).startSession(user);
      }
      return user;
    } catch (_) {
      await storage.clear();
      rethrow;
    }
  }

  Future<AuthResult> signIn({
    required String phone,
    required String password,
  }) =>
      _run((r) async =>
          _startSession(r, await r.signIn(phone, password), animate: true));

  Future<AuthResult> signInWithGoogle({bool animate = false}) =>
      _run((r) async {
        final token = await r.signInWithGoogle();
        return token == null
            ? null // cancelled
            : _startSession(r, token, animate: animate);
      });

  Future<AuthError?> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
    required String phoneNumber,
    required DateTime birthDate,
    String? address,
  }) async {
    final result = await _run((r) async {
      _resetting = false;
      _registeredPhoneNumber = await r.register(
        name: name,
        email: email,
        password: password,
        passwordConfirmation: passwordConfirmation,
        phoneNumber: phoneNumber,
        birthDate: birthDate,
        address: address,
      );
      return null;
    });
    return result.error;
  }

  Future<AuthError?> sendResetCode(String phone) async {
    final result = await _run((r) async {
      await r.sendResetCode(phone);
      _registeredPhoneNumber = phone;
      _resetting = true;
      return null;
    });
    return result.error;
  }

  Future<AuthError?> verifyCode(String otp) async {
    final result = await _run((r) async {
      final phone = _registeredPhoneNumber;
      if (phone == null) {
        throw AuthException(AuthErrorCode.missingPhoneNumber);
      }
      if (_resetting) {
        _resetToken = await r.verifyResetCode(otp, phone);
        return null;
      }
      return _startSession(r, await r.verifyCode(otp, phone));
    });
    return result.error;
  }

  Future<AuthError?> setNewPassword(String password) async {
    final result = await _run((r) async {
      await r.resetPassword(_resetToken!, password);
      _resetToken = null;
      return null;
    });
    return result.error;
  }

  Future<AuthError?> completeProfile(
    String phone,
    DateTime birthDate, [
    String? address,
  ]) async {
    final result = await _run((r) async {
      await r.completeProfile(phone, birthDate, address);
      final user = await r.getCurrentUser();
      ref.read(authProvider.notifier).startSession(user);
      return user;
    });
    return result.error;
  }

  Future<AuthError?> resendCode() async {
    final result = await _run((r) async {
      final phone = _registeredPhoneNumber;
      if (phone == null) {
        throw AuthException(AuthErrorCode.missingPhoneNumber);
      }
      await r.sendResetCode(phone);
      return null;
    });
    return result.error;
  }
}