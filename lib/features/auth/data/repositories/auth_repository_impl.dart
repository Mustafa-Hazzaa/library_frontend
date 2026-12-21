import 'package:dio/dio.dart';
import 'package:library_frontend/features/auth/domain/entities/user.dart';

import '../../../../core/errors/error_mapper.dart';
import '../../../../core/errors/exceptions/app_exception.dart';
import '../../domain/entities/auth_session.dart';
import '../../domain/entities/auth_types.dart';
import '../../domain/repositories/auth_repository.dart';
import '../data_source/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl({required this._remote,});

  final AuthRemoteDataSource _remote;
@override
Future<User> register({
  required String name,
  required String email,
  required String password,
  required String passwordConfirmation,
  required String phoneNumber,
  required DateTime birthDate,
  String? address,
}) async {
  try {
    return await _remote.register(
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
  Future<User> getCurrentUser() async {
    try {
      final userModel = await _remote.getCurrentUser();
      return userModel.toEntity();
    } on DioException catch (e) {
      throw ErrorMapper.fromDioException(e);
    }
  }

@override
Future<String> verifyCode(String otp, String phoneNumber) async {
  try {
    return await _remote.verifyCode(otp, phoneNumber);
  } on DioException catch (e) {
    throw ErrorMapper.fromDioException(e);
  }
}
  @override
  Future<void> setNewPassword(String password) => throw _notAvailable();

  @override
  Future<AuthSession> signInWithProvider(SocialProvider provider) =>
      throw _notAvailable();

  UnknownException _notAvailable() =>
      const UnknownException(message: 'This feature is not available yet.');

  @override
  Future<AuthSession> signIn({required String id, required String password}) {
    throw UnimplementedError();
  }

  @override
  Future<void> sendResetLink(String email) {
    // TODO: implement sendResetLink
    throw UnimplementedError();
  }
}
