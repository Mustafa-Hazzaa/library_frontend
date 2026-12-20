import 'package:dio/dio.dart';

import '../../../../core/errors/error_mapper.dart';
import '../../../../core/errors/exceptions/app_exception.dart';
import '../../../../core/storage/token_storage.dart';
import '../../domain/entities/auth_session.dart';
import '../../domain/entities/auth_types.dart';
import '../../domain/repositories/auth_repository.dart';
import '../data_source/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl({
    required this._remote,
    required this._tokens,
  });

  final AuthRemoteDataSource _remote;
  final TokenStorage _tokens;

  @override
  Future<AuthSession> signIn({
    required String id,
    required String password,
  }) async {
    try {
      final result = await _remote.login(id: id, password: password);
      await _tokens.save(result.token);

      return AuthSession(
        role: result.role,
        token: result.token,
        user: result.user.toEntity(),
      );
    } on DioException catch (e) {
      throw ErrorMapper.fromDioException(e);
    }
  }

  @override
  Future<void> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
    required String phoneNumber,
    required DateTime birthDate,
    String? address,
  }) async {
    try {
      await _remote.register(
        name: name,
        email: email,
        password: password,
        passwordConfirmation: passwordConfirmation,
        phoneNumber: phoneNumber,
        birthDate: birthDate,
        address: address,
      );
    } on DioException catch (e) {
      throw ErrorMapper.fromDioException(e);
    }
  }


  @override
  Future<void> sendResetLink(String email) => throw _notAvailable();

  @override
  Future<void> verifyCode(String code) => throw _notAvailable();

  @override
  Future<void> setNewPassword(String password) => throw _notAvailable();

  @override
  Future<AuthSession> signInWithProvider(SocialProvider provider) =>
      throw _notAvailable();

  UnknownException _notAvailable() =>
      const UnknownException(message: 'This feature is not available yet.');
}