import 'package:dio/dio.dart';

import '../model/google_auth_result.dart';
import '../model/user_model.dart';

class AuthRemoteDataSource {
  const AuthRemoteDataSource({required this._dio});

  final Dio _dio;

  // ==================================================
  // REGISTER
  // ==================================================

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
      '/register',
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

  // ==================================================
  // LOGIN
  // ==================================================

  Future<String> signIn({String? phone , String? email,required String password}) async {
    final response = await _dio.post(
      '/login',
      data: {'phone_number': phone, 'email': email, 'password': password},
    );

    return response.data['token'];
  }

  // ==================================================
  // REGISTER OTP
  // ==================================================

  Future<String> verifyCode(String otp, String phoneNumber) async {
    final response = await _dio.post(
      '/verify-otp',
      data: {'otp': otp, 'phone_number': phoneNumber},
    );

    return response.data['token'];
  }

  Future<void> reSendOtp(String phoneNumber) async {
    await _dio.post('resend-otp', data: {'phone_number': phoneNumber});
  }

  // ==================================================
  // GOOGLE AUTHENTICATION
  // ==================================================

  Future<GoogleAuthResult> signInWithGoogle(String idToken) async {
    final response = await _dio.post(
      '/auth/google',
      data: {'id_token': idToken},
    );

    final data = response.data;

    if (data['status'] == 'registration_required') {
      return GoogleAuthResult.registrationRequired(message: data['message']);
    }

    return GoogleAuthResult.authenticated(
      user: UserModel.fromJson(data['user']),
      token: data['token'],
    );
  }

  Future<GoogleAuthResult> verifyOtpForGoogle(String otp, String phone) async {
    final response = await _dio.post(
      '/auth/google/verify-phone',
      data: {'otp': otp, 'phone_number': phone},
    );
    final data = response.data;

    return GoogleAuthResult.authenticated(
      user: UserModel.fromJson(data['user']),
      token: data['token'],
    );
  }

  Future<void> reSendOtpForGoogle(String phoneNumber) async {
    await _dio.post(
      '/auth/google/resend-otp',
      data: {'phone_number': phoneNumber},
    );
  }

  Future<void> completeProfileForGoogle(
    String token,
    String phone,
    DateTime birthDate,
    String? address,
  ) async {
    await _dio.post(
      '/auth/google/register',
      data: {
        'phone_number': phone,
        'birth_date': birthDate.toIso8601String(),
        'address': address,
        'id_token': token,
      },
    );
  }

  // ==================================================
  // FORGOT PASSWORD
  // ==================================================

  Future<void> sendResetCode(String phone) async {
    await _dio.post('/password/forgot', data: {'phone_number': phone});
  }

  Future<String> verifyResetCode(String otp, String phone) async {
    final response = await _dio.post(
      '/password/verify-otp',
      data: {'otp': otp, 'phone_number': phone},
    );

    return response.data['token'];
  }

  Future<void> resetPassword(
    String resetToken,
    String password,
    String phoneNumber,
  ) async {
    await _dio.post(
      '/password/reset',
      data: {
        'phone_number': phoneNumber,
        'new_password': password,
        'new_password_confirmation': password,
      },
      options: Options(
        headers: {
          'X-Password-Reset-Token' : resetToken
        },
      ),
    );
  }

  // ==================================================
  // CURRENT USER
  // ==================================================

  Future<UserModel> getCurrentUser() async {
    final response = await _dio.get('/profile');

    return UserModel.fromJson(response.data['user']);
  }

  // ==================================================
  // LOGOUT
  // ==================================================

  Future<void> signOut(String token) async {
    await _dio.post(
      '/logout',
      options: Options(headers: {'Authorization': 'Bearer $token'}),
    );
  }
}
