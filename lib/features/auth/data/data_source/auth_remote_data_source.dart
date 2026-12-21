import 'package:dio/dio.dart';

import '../model/user_model.dart';

class AuthRemoteDataSource {
  const AuthRemoteDataSource({required this._dio});
  final Dio _dio;

 Future<void> register({
  required String name,
  required String email,
  required String password,
  required String passwordConfirmation,
  required String phoneNumber,
  required DateTime birthDate,
  String? address,
}) async {
  await _dio.post(
    'register',
    data: {
      'name': name,
      'email': email,
      'password': password,
      'password_confirmation': passwordConfirmation,
      'phone_number': phoneNumber,
      'birth_date': birthDate.toIso8601String(),
      'address': address,
    },
  );
}


Future<UserModel> getCurrentUser() async {
  final response = await _dio.get('profile');

  return UserModel.fromJson(response.data);
}

}
