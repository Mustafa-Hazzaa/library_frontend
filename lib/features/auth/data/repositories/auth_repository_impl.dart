import 'package:dio/dio.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../../../core/errors/error_mapper.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../data_source/auth_remote_data_source.dart';
import '../model/google_auth_result.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({required AuthRemoteDataSource remote})
      : _remote = remote;

  final AuthRemoteDataSource _remote;

  Future<void>? _googleInit;

  Future<void> _initGoogle() =>
      _googleInit ??= GoogleSignIn.instance.initialize(
        serverClientId: 'ID',
      );

  // ==========================
  // ERROR HANDLING
  // ==========================

  Future<T> _guard<T>(Future<T> Function() job) async {
    try {
      return await job();
    } on DioException catch (e) {
      throw ErrorMapper.fromDioException(e);
    }
  }

  // ==========================
  // REGISTER
  // ==========================

  @override
  Future<String> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
    required String phoneNumber,
    required DateTime birthDate,
    String? address,
  }) =>
      _guard(
        () => _remote.register(
          name: name,
          email: email,
          password: password,
          passwordConfirmation: passwordConfirmation,
          phoneNumber: phoneNumber,
          birthDate: birthDate,
          address: address,
        ),
      );

  // ==========================
  // LOGIN
  // ==========================

  @override
  Future<String> signIn(String phone, String password) =>
      _guard(() => _remote.signIn(phone, password));

  // ==========================
  // REGISTER OTP
  // ==========================

  @override
  Future<String> verifyCode(String otp, String phoneNumber) =>
      _guard(() => _remote.verifyCode(otp, phoneNumber));

  @override
  Future<void> resendOtp(String phoneNumber) =>
      _guard(() => _remote.reSendOtp(phoneNumber));

  // ==========================
  // GOOGLE LOGIN
  // ==========================

  @override
  Future<GoogleAuthResult?> signInWithGoogle() =>
      _guard(() async {
        try {
          await _initGoogle();

          final account =
              await GoogleSignIn.instance.authenticate();

          final idToken = account.authentication.idToken;

          if (idToken == null) {
            throw StateError('Google ID token is missing');
          }

          return await _remote.signInWithGoogle(idToken);
        } on GoogleSignInException catch (e) {
          if (e.code == GoogleSignInExceptionCode.canceled) {
            return null;
          }

          rethrow;
        }
      });

  // ==========================
  // GOOGLE REGISTRATION OTP
  // ==========================

  @override
  Future<GoogleAuthResult> verifyOtpForGoogle(
    String otp,
    String phone,
  ) =>
      _guard(
        () => _remote.verifyOtpForGoogle(otp, phone),
      );

  // ==========================
  // GOOGLE COMPLETE PROFILE
  // ==========================

  @override
  Future<void> completeProfile(
    String phone,
    DateTime birthDate,
    String? address,
    String token,
  ) =>
      _guard(
        () => _remote.completeProfileForGoogle(
          token,
          phone,
          birthDate,
          address,
        ),
      );

  // ==========================
  // FORGOT PASSWORD
  // ==========================

  @override
  Future<void> sendResetCode(String phone) =>
      _guard(() => _remote.sendResetCode(phone));

  @override
  Future<String> verifyResetCode(
    String otp,
    String phone,
  ) =>
      _guard(() => _remote.verifyResetCode(otp, phone));

  @override
  Future<void> resetPassword(
    String resetToken,
    String password,
  ) =>
      _guard(
        () => _remote.resetPassword(resetToken, password),
      );

  // ==========================
  // CURRENT USER
  // ==========================

  @override
  Future<User> getCurrentUser() =>
      _guard(() async {
        final model = await _remote.getCurrentUser();
        return model.toEntity();
      });

  // ==========================
  // LOGOUT
  // ==========================

  @override
  Future<void> signOut() async {
    try {
      await _guard(() => _remote.signOut());
    } finally {
      await _initGoogle();
      await GoogleSignIn.instance.signOut();
    }
  }
}