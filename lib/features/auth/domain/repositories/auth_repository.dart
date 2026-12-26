import '../entities/user.dart';
import '../../data/model/google_auth_result.dart';

abstract class AuthRepository {
  // Register
  Future<String> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
    required String phoneNumber,
    required DateTime birthDate,
    String? address,
  });

  // Login
  Future<String> signIn(String phone, String password);

  // Register OTP
  Future<String> verifyCode(String otp, String phoneNumber);

  Future<void> resendOtp(String phoneNumber);

  // Google authentication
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

  // Forgot password
  Future<void> sendResetCode(String phone);

  Future<String> verifyResetCode(String otp, String phone);

  Future<void> resetPassword(
    String resetToken,
    String password,
    String phoneNumber,
  );

  // Current user
  Future<User> getCurrentUser();

  // Logout
  Future<void> signOut(String token);
}