import 'package:dio/dio.dart';
import 'package:library_frontend/features/auth/data/model/user_model.dart';
import 'package:library_frontend/features/auth/domain/entities/auth_state.dart';
import 'package:library_frontend/features/auth/domain/entities/user.dart';
import 'package:library_frontend/features/auth/presentation/providers/auth_notifier.dart';

import '../../../../core/constants/enums.dart';
import '../../../../core/errors/error_mapper.dart';
// import '../../../../core/errors/exceptions/app_exception.dart';
// import '../../domain/entities/auth_session.dart';
// import '../../domain/entities/auth_types.dart';
import '../../domain/repositories/auth_repository.dart';
import '../data_source/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl({required this._remote,});

  final AuthRemoteDataSource _remote;
@override
Future<String> register({
  required String name,
  required String email,
  required String password,
  required String passwordConfirmation,
  required String phoneNumber,
  required DateTime birthDate,
  String? address,
}) async {
  try {
    final String registeredPhoneNumber = await _remote.register(
      name: name,
      email: email,
      password: password,
      passwordConfirmation: passwordConfirmation,
      phoneNumber: phoneNumber,
      birthDate: birthDate,
      address: address,
    );

    return registeredPhoneNumber;
  } on DioException catch (e) {
    throw ErrorMapper.fromDioException(e);
  }
}

@override
Future<User> getCurrentUser() async {
  try {
    final user = await _remote.getCurrentUser();
    return user.toEntity();
  } on DioException catch (e) {
    throw ErrorMapper.fromDioException(e);
  }
}

  @override
  Future<void> sendResetLink(String email) {
    // TODO: implement sendResetLink
    throw UnimplementedError();
  }

  @override
  Future<void> setNewPassword(String password) {
    // TODO: implement setNewPassword
    throw UnimplementedError();
  }

  @override
  Future<AuthState> signIn({required String phoneNumber, required String password}) {
    // TODO: implement signIn
    throw UnimplementedError();
  }

  @override
  Future<User> signInWithProvider(SocialProvider provider) {
    // TODO: implement signInWithProvider
    throw UnimplementedError();
  }

@override
Future<String> verifyCode(String otp, String phoneNumber) async {
  try {
    return await _remote.verifyCode(otp, phoneNumber);
  } on DioException catch (e) {
    throw ErrorMapper.fromDioException(e);
  }
}


}
