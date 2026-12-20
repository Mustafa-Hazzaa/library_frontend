import 'package:dio/dio.dart';

import '../model/user_model.dart';

class AuthRemoteDataSource {
  const AuthRemoteDataSource({required this._dio});
  final Dio _dio;

  Future<UserModel> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
    required String phoneNumber,
    required DateTime birthDate,
    String? address,
  }) async {
    final result = await _dio.post(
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
    return UserModel.fromJson(result.data['user']);
  }

Future<({String token, String role, UserModel user})> login({
  required String id,
  required String password,
}) async {
  final isEmail = id.contains('@');
  final isPhoneNumber = RegExp(r'^\d{10}$').hasMatch(id);

  final result = await _dio.post('login', data: {
    if (isEmail) 'email': id else 'phone_number': id,
    'password': password,
  });

  final data = result.data as Map<String, dynamic>;
  return (
    token: data['token'] as String,                         
    role: (data['role'] ?? data['user']['role']) as String, 
    user: UserModel.fromJson(data['user']),
  );
}
}
