import '../../../../core/errors/error_mapper.dart';
import 'package:dio/dio.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../data_source/auth_remote_data_source.dart';
import '../model/google_auth_result.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({required this._remote});

  final AuthRemoteDataSource _remote;

  Future<void>? _googleInit;
  String? _googleIdToken;

  // ==========================
  // INITIALIZATION
  // ==========================
Future<void> _initGoogle() =>
    _googleInit ??= GoogleSignIn.instance.initialize(
      serverClientId:
          '531123941185-otf1sl96k6p7njgq9ea5305ljngipnrs.apps.googleusercontent.com',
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
  }) => _guard(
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
  // GOOGLE
  // ==========================

  @override
  Future<GoogleAuthResult?> signInWithGoogle() => _guard(() async {
    try {
      await _initGoogle();

      final account = await GoogleSignIn.instance.authenticate();

      final idToken = account.authentication.idToken;

      if (idToken == null) {
        throw StateError('Google ID token is missing');
      }

      _googleIdToken = idToken;
      return await _remote.signInWithGoogle(idToken);
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        return null;
      }

      rethrow;
    }
  });

  @override
  Future<GoogleAuthResult> verifyOtpForGoogle(String otp, String phone) =>
      _guard(() => _remote.verifyOtpForGoogle(otp, phone));

  @override
  Future<void> completeProfile(
    String phone,
    DateTime birthDate,
    String? address,
  ) => _guard(() {
    final idToken = _googleIdToken;
    if (idToken == null) throw StateError('Sign in with Google first.');
    return _remote.completeProfileForGoogle(idToken, phone, birthDate, address);
  });

  @override
  Future<void> resendOtpForGoogle(String phoneNumber) {
    return _guard(() => _remote.reSendOtpForGoogle(phoneNumber));
  }

  // ==========================
  // FORGOT PASSWORD
  // ==========================

  @override
  Future<void> sendResetCode(String phone) =>
      _guard(() => _remote.sendResetCode(phone));

  @override
  Future<String> verifyResetCode(String otp, String phone) =>
      _guard(() => _remote.verifyResetCode(otp, phone));

  @override
  Future<void> resetPassword(String resetToken, String password, String phoneNumber) =>
      _guard(() => _remote.resetPassword(resetToken, password, phoneNumber));

  // ==========================
  // CURRENT USER
  // ==========================

  @override
  Future<User> getCurrentUser() => _guard(() async {
    final model = await _remote.getCurrentUser();
    return model.toEntity();
  });

  // ==========================
  // LOGOUT
  // ==========================

  @override
  Future<void> signOut(String token) async {
    try {
      await _initGoogle();
      await GoogleSignIn.instance.signOut();
    } finally {
      await _guard(() => _remote.signOut(token));
    }
  }
}
