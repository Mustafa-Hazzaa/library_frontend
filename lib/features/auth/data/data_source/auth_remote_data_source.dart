import 'package:dio/dio.dart';

import '../model/user_model.dart';

class AuthRemoteDataSource {
  const AuthRemoteDataSource({required this._dio});
  final Dio _dio;

  Future<String> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
    required String phoneNumber,
    required DateTime birthDate,
    String? address,
  }) async {
    final response = await _dio.post(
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

    return response.data['phone_number'];
  }

  Future<UserModel> getCurrentUser() async {
    final response = await _dio.get('user');

    return UserModel.fromJson(response.data);
  }

  Future<String> verifyCode(String otp, String phoneNumber) async {
    final response = await _dio.post(
      'verify-otp',
      data: {'otp': otp, 'phone_number': phoneNumber},
    );

    return response.data['token'];
  }

  Future<String> signInWithGoogle(String idToken) async {
    final res = await _dio.post('auth/google', data: {'id_token': idToken});
    return res.data['token'];
  }

  Future<void> completeProfile(
    String phone,
    DateTime birthDate,
    String? address,
  ) => _dio.post(
    'complete-profile',
    data: {
      'phone_number': phone,
      'birth_date': birthDate.toIso8601String(),
      "address": address,
    },
  );

  Future<String> signIn(String phone, String password) async {
    final res = await _dio.post(
      'login',
      data: {'phone_number': phone, 'password': password},
    );
    return res.data['token'];
  }

  Future<void> sendResetCode(String phone) =>
      _dio.post('forgot-password', data: {'phone_number': phone});

  Future<String> verifyResetCode(String otp, String phone) async {
    final res = await _dio.post(
      'verify-reset-otp',
      data: {'otp': otp, 'phone_number': phone},
    );
    return res.data['reset_token'];
  }

  Future<void> resetPassword(String resetToken, String password) => _dio.post(
    'reset-password',
    data: {
      'reset_token': resetToken,
      'password': password,
      'password_confirmation': password,
    },
  );

  Future<void> signOut() => _dio.post('logout');
}
