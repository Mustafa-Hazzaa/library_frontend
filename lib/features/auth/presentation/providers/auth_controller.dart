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
import '../../data/model/google_auth_result.dart';

part 'auth_controller.g.dart';

@Riverpod(keepAlive: true)
class AuthController extends _$AuthController {
  @override
  bool build() => false;

  // ==========================
  // FLOW STATE
  // ==========================

  String? _registeredPhoneNumber;
  String? _resetToken;
  String? _googleRegistrationToken;

  OtpPurpose _otpPurpose = OtpPurpose.register;

  String? get registeredPhoneNumber => _registeredPhoneNumber;
  String? get resetToken => _resetToken;

  String? get googleRegistrationToken => _googleRegistrationToken;

  OtpPurpose get otpPurpose => _otpPurpose;

  bool get isResetting => _otpPurpose == OtpPurpose.resetPassword;

  // ==========================
  // REQUEST HANDLER
  // ==========================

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

  // ==========================
  // SESSION
  // ==========================

  Future<User> _startSession(
    AuthRepository r,
    String token, {
    bool animate = false,
  }) async {
    final storage = ref.read(tokenStorageProvider);

    await storage.save(token);

    try {
      final user = await r.getCurrentUser();

      if (!animate || user.needsSetup) {
        ref.read(authProvider.notifier).startSession(user);
      }

      return user;
    } catch (_) {
      await storage.clear();
      rethrow;
    }
  }

  // ==========================
  // LOGIN
  // ==========================

  Future<AuthResult> signIn({required String phone, required String password}) {
    return _run((r) async {
      final token = await r.signIn(phone, password);

      return _startSession(r, token, animate: true);
    });
  }

  // ==========================
  // REGISTER
  // ==========================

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
      final phone = await r.register(
        name: name,
        email: email,
        password: password,
        passwordConfirmation: passwordConfirmation,
        phoneNumber: phoneNumber,
        birthDate: birthDate,
        address: address,
      );

      _registeredPhoneNumber = phone;
      _otpPurpose = OtpPurpose.register;

      _resetToken = null;
      _googleRegistrationToken = null;

      return null;
    });

    return result.error;
  }

  // ==========================
  // GOOGLE LOGIN
  // ==========================

  Future<AuthResult> signInWithGoogle({bool animate = false}) {
    return _run((r) async {
      final result = await r.signInWithGoogle();

      if (result == null) {
        return null;
      }

      switch (result) {
        case GoogleAuthenticated():
          return _startSession(r, result.token, animate: animate);

        case GoogleRegistrationRequired():
          return null;
      }
    });
  }

  // ==========================
  // GOOGLE REGISTRATION
  // ==========================

  void startGoogleOtp(String phone) {
    _registeredPhoneNumber = phone;
    _otpPurpose = OtpPurpose.google;

    _resetToken = null;
    _googleRegistrationToken = null;
  }

  // ==========================
  // FORGOT PASSWORD
  // ==========================

  Future<AuthError?> sendResetCode(String phone) async {
    final result = await _run((r) async {
      await r.sendResetCode(phone);

      _registeredPhoneNumber = phone;
      _otpPurpose = OtpPurpose.resetPassword;

      _resetToken = null;
      _googleRegistrationToken = null;

      return null;
    });

    return result.error;
  }

  // ==========================
  // VERIFY OTP
  // ==========================

  Future<AuthError?> verifyCode(String otp) async {
    final result = await _run((r) async {
      final phone = _registeredPhoneNumber;

      if (phone == null) {
        throw AuthException(AuthErrorCode.missingPhoneNumber);
      }

      switch (_otpPurpose) {
        case OtpPurpose.register:
          final token = await r.verifyCode(otp, phone);

          return _startSession(r, token);

        case OtpPurpose.google:
          final result = await r.verifyOtpForGoogle(otp, phone);

          switch (result) {
            case GoogleAuthenticated():
              _googleRegistrationToken = result.token;
              return null;

            case GoogleRegistrationRequired():
              throw StateError('Google phone verification was not completed.');
          }

        case OtpPurpose.resetPassword:
          _resetToken = await r.verifyResetCode(otp, phone);

          return null;
      }
    });

    return result.error;
  }

  // ==========================
  // RESEND OTP
  // ==========================

  Future<AuthError?> resendCode() async {
    final result = await _run((r) async {
      final phone = _registeredPhoneNumber;

      if (phone == null) {
        throw AuthException(AuthErrorCode.missingPhoneNumber);
      }

      switch (_otpPurpose) {
        case OtpPurpose.register:
        case OtpPurpose.google:
          await r.resendOtp(phone);
          break;

        case OtpPurpose.resetPassword:
          await r.sendResetCode(phone);
          break;
      }

      return null;
    });

    return result.error;
  }

  // ==========================
  // RESET PASSWORD
  // ==========================

  Future<AuthError?> setNewPassword(String password) async {
    final result = await _run((r) async {
      await r.resetPassword(_resetToken!, password);

      _resetToken = null;
      _registeredPhoneNumber = null;
      _otpPurpose = OtpPurpose.register;

      return null;
    });

    return result.error;
  }

  // ==========================
  // COMPLETE GOOGLE PROFILE
  // ==========================

  Future<AuthError?> completeProfile(
    String phone,
    DateTime birthDate, [
    String? address,
  ]) async {
    final result = await _run((r) async {
      final token = _googleRegistrationToken;

      if (token == null) {
        throw StateError('Google registration token is missing.');
      }

      await r.completeProfile(phone, birthDate, address, token);

      final user = await _startSession(r, token);

      _googleRegistrationToken = null;
      _registeredPhoneNumber = null;
      _otpPurpose = OtpPurpose.register;

      return user;
    });

    return result.error;
  }
}
