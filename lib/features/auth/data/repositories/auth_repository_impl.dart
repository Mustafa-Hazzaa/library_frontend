import 'package:dio/dio.dart';
import 'package:library_frontend/features/auth/data/model/user_model.dart';
import 'package:library_frontend/features/auth/domain/entities/auth_state.dart';
import 'package:library_frontend/features/auth/domain/entities/auth_types.dart';
import 'package:library_frontend/features/auth/domain/entities/user.dart';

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
    final UserModel user = await _remote.register(
      name: name,
      email: email,
      password: password,
      passwordConfirmation: passwordConfirmation,
      phoneNumber: phoneNumber,
      birthDate: birthDate,
      address: address,
    );

    return user.toEntity();
  } on DioException catch (e) {
    throw ErrorMapper.fromDioException(e);
  }
}

  @override
  Future<User> getCurrentUser() async{
      final UserModel userModel =await _remote.getCurrentUser();
      return userModel.toEntity();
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
  Future<AuthState> signInWithProvider(SocialProvider provider) {
    // TODO: implement signInWithProvider
    throw UnimplementedError();
  }

  @override
  Future<String> verifyCode(String otp, String phoneNumber) {
    // TODO: implement verifyCode
    throw UnimplementedError();
  }


}
