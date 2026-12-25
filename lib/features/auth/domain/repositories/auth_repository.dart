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

  Future<String> verifyCode(String otp, String phoneNumber);

  Future<User> getCurrentUser();

  Future<String?> signInWithGoogle();

  Future<String> signIn(String phone, String password);
  Future<void> sendResetCode(String phone);
  Future<String> verifyResetCode(String otp, String phone);
  Future<void> resetPassword(String resetToken, String password);

  Future<void> completeProfile(
    String phone,
    DateTime birthDate,
    String address,
  );
}
