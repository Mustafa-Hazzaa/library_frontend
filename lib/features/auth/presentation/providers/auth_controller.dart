import '../../../../core/errors/app_error.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/error_code.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/constants/enums.dart';
import '../../../../core/storage/token_storage.dart';
import '../../data/repositories/auth_repository_provider.dart';
import '../../domain/entities/user.dart';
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

  OtpPurpose _otpPurpose = OtpPurpose.register;

  String? get registeredPhoneNumber => _registeredPhoneNumber;
  String? get resetToken => _resetToken;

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
    } on AppException catch (e) {
      return AuthResult(error: AppError(e.code, e.message));
    } catch (e, stack) {
      // Google sign-in failures, unexpected response shapes, bugs.
      debugPrint('Auth error: $e\n$stack');
      return const AuthResult(error: AppError(ErrorCode.unknown));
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

  Future<AuthResult> signIn({String? phone, String? email, required String password}) {
    return _run((r) async {
      final token = await r.signIn(phone: phone, email: email, password: password);

      return _startSession(r, token, animate: true);
    });
  }

  // ==========================
  // REGISTER
  // ==========================

  Future<AppError?> register({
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

      return null;
    });

    return result.error;
  }

  // ==========================
  // GOOGLE LOGIN
  // ==========================

  Future<AuthResult> signInWithGoogle({bool animate = false}) async {
    var needsRegistration = false;

    final result = await _run((r) async {
      final google = await r.signInWithGoogle();

      switch (google) {
        case null: // cancelled
          return null;
        case GoogleAuthenticated():
          return _startSession(r, google.token, animate: animate);
        case GoogleRegistrationRequired():
          needsRegistration = true;
          return null;
      }
    });

    return AuthResult(
      user: result.user,
      error: result.error,
      needsRegistration: needsRegistration,
    );
  }

  // ==========================
  // GOOGLE REGISTRATION
  // ==========================

  void startGoogleOtp(String phone) {
    _registeredPhoneNumber = phone;
    _otpPurpose = OtpPurpose.google;

    _resetToken = null;
  }

  // ==========================
  // FORGOT PASSWORD
  // ==========================

  Future<AppError?> sendResetCode(String phone) async {
    final result = await _run((r) async {
      await r.sendResetCode(phone);

      _registeredPhoneNumber = phone;
      _otpPurpose = OtpPurpose.resetPassword;

      _resetToken = null;

      return null;
    });

    return result.error;
  }

  // ==========================
  // VERIFY OTP
  // ==========================

  /// With [animate], the returned user's session is left for the book
  /// animation to start.
  Future<AuthResult> verifyCode(String otp, {bool animate = false}) {
    return _run((r) async {
      final phone = _registeredPhoneNumber;

      if (phone == null) {
        throw AuthException(ErrorCode.missingPhoneNumber);
      }

      switch (_otpPurpose) {
        case OtpPurpose.register:
          final token = await r.verifyCode(otp, phone);

          return _startSession(r, token, animate: animate);

        case OtpPurpose.google:
          final result = await r.verifyOtpForGoogle(otp, phone);

          switch (result) {
            case GoogleAuthenticated():
              return _startSession(r, result.token, animate: animate);

            case GoogleRegistrationRequired():
              throw StateError('Google phone verification was not completed.');
          }

        case OtpPurpose.resetPassword:
          _resetToken = await r.verifyResetCode(otp, phone);

          return null;
      }
    });
  }

  // ==========================
  // RESEND OTP
  // ==========================

  Future<AppError?> resendCode() async {
    final result = await _run((r) async {
      final phone = _registeredPhoneNumber;

      if (phone == null) {
        throw AuthException(ErrorCode.missingPhoneNumber);
      }

      switch (_otpPurpose) {
        case OtpPurpose.register:
          await r.resendOtp(phone);
          break;

        case OtpPurpose.google:
          await r.resendOtpForGoogle(phone);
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

  Future<AppError?> setNewPassword(String password) async {
    final result = await _run((r) async {
      await r.resetPassword(_resetToken!, password, _registeredPhoneNumber!);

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

  Future<AppError?> completeProfile(
    String phone,
    DateTime birthDate, [
    String? address,
  ]) async {
    final result = await _run((r) async {
      await r.completeProfile(phone, birthDate, address);
      startGoogleOtp(phone);

      return null;
    });

    return result.error;
  }
}
