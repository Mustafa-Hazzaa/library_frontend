import 'package:dio/dio.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:library_frontend/features/auth/domain/entities/user.dart';

import '../../../../core/errors/error_mapper.dart';
import '../../domain/repositories/auth_repository.dart';
import '../data_source/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({required this._remote});

  final AuthRemoteDataSource _remote;
  Future<void>? _googleInit;
  Future<void> _initGoogle() =>
      _googleInit ??= GoogleSignIn.instance.initialize(serverClientId: 'ID');

  Future<T> _guard<T>(Future<T> Function() job) async {
    try {
      return await job();
    } on DioException catch (e) {
      throw ErrorMapper.fromDioException(e);
    }
  }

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

  @override
  Future<User> getCurrentUser() =>
      _guard(() async => (await _remote.getCurrentUser()).toEntity());

  @override
  Future<String> signIn(String phone, String password) =>
      _guard(() => _remote.signIn(phone, password));

  @override
  Future<String?> signInWithGoogle() => _guard(() async {
    try {
      await _initGoogle();
      final account = await GoogleSignIn.instance.authenticate();
      return await _remote.signInWithGoogle(account.authentication.idToken!);
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) return null;
      rethrow;
    }
  });

  @override
  Future<String> verifyCode(String otp, String phoneNumber) =>
      _guard(() => _remote.verifyCode(otp, phoneNumber));

  @override
  Future<void> sendResetCode(String phone) =>
      _guard(() => _remote.sendResetCode(phone));

  @override
  Future<String> verifyResetCode(String otp, String phone) =>
      _guard(() => _remote.verifyResetCode(otp, phone));

  @override
  Future<void> resetPassword(String resetToken, String password) =>
      _guard(() => _remote.resetPassword(resetToken, password));

  @override
  Future<void> completeProfile(
    String phone,
    DateTime birthDate,
    String? address,
  ) => _guard(() => _remote.completeProfile(phone, birthDate, address));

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
