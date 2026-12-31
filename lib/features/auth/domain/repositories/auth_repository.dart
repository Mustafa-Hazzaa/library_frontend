import '../entities/user.dart';
import '../../data/model/google_auth_result.dart';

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

  Future<String> signIn({String? phone, String? email, required String password});

  Future<String> verifyCode(String otp, String phoneNumber);

  Future<void> resendOtp(String phoneNumber);

  Future<GoogleAuthResult?> signInWithGoogle();

  Future<GoogleAuthResult> verifyOtpForGoogle(
    String otp,
    String phone,
  );
  
  Future<void> resendOtpForGoogle(String phoneNumber);

  Future<void> completeProfile(
    String phone,
    DateTime birthDate,
    String? address,
  );

  Future<void> sendResetCode(String phone);

  Future<String> verifyResetCode(String otp, String phone);

  Future<void> resetPassword(
    String resetToken,
    String password,
    String phoneNumber,
  );

  Future<User> getCurrentUser();

  Future<void> signOut(String token);
}