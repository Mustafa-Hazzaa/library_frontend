import 'package:library_frontend/features/auth/domain/entities/auth_state.dart';

import '../../../../core/constants/enums.dart';
import '../entities/user.dart';

abstract class AuthRepository {
  Future<String> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
    required String phoneNumber,
    required DateTime birthDate,
    String? address,
  });

  Future<AuthState> signIn({
    required String phoneNumber,
    required String password,
  });

  Future<String> verifyCode(String otp, String phoneNumber);

  Future<void> setNewPassword(String password);

  Future<User> getCurrentUser();

  Future<String?> signInWithGoogle();

  Future<void> sendResetLink(String email) async {}

  Future<void> completeProfile(String phone, DateTime birthDate,String address);
}
