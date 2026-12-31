import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/error_code.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../../../core/constants/enums.dart';
import '../../../../core/storage/token_storage.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../model/google_auth_result.dart';
import '../model/user_model.dart';

class FakeAuthRepository implements AuthRepository {
  FakeAuthRepository(this._tokens);

  // ── Test switches ──────────────────────────────────

  static const useRealGoogle = false;
  static const failGoogle = false;
  static const failSession = false;
  static const failSignOut = false;

  static const _storage = FlutterSecureStorage();
  static const _doneKey = 'fake_google_done';

  final TokenStorage _tokens;

  User? _user;

  // Google sign-up in progress.
  bool _googlePending = false;
  DateTime? _pendingBirthDate;
  String? _pendingAddress;
  Future<void>? _googleInit;

  // ── Google initialization ───────────────────────────

  Future<void> _initGoogle() {
    return _googleInit ??= GoogleSignIn.instance.initialize(
      serverClientId: 'YOUR_WEB_CLIENT_ID',
    );
  }

  // ── Helpers ─────────────────────────────────────────

  Future<void> _wait() {
    return Future.delayed(
      const Duration(milliseconds: 700),
    );
  }

  void _checkPhone(String phone) {
    if (phone == '0900000000') {
      throw const NetworkException();
    }

    if (phone == '0900000001') {
      throw const ServerException();
    }

    if (phone == '0900000002') {
      throw ValidationException(
        message: 'Phone already used',
        fieldErrors: {},
      );
    }
  }

  void _checkOtp(String otp) {
    if (otp.startsWith('9')) {
      throw const ServerException();
    }

    if (!otp.startsWith('1')) {
      throw AuthException(ErrorCode.wrongCode);
    }
  }

  User _makeUser({
    String? phone,
    DateTime? birthDate,
    String? address,
  }) {
    return User(
      id: 1,
      name: 'Test User',
      email: 'test@gmail.com',
      phoneNumber: phone,
      birthDate: birthDate,
      address: address,
      role: MemberType.user,
      avatar: 0
    );
  }

  User get _fullUser => _makeUser(
    phone: '0999999999',
    birthDate: DateTime(2004),
  );

  Future<User> _googleUser() async {
    final completed = await _storage.read(key: _doneKey);

    return completed == 'yes' ? _fullUser : _makeUser();
  }

  UserModel _toUserModel(User user) {
    return UserModel(
      id: user.id,
      name: user.name,
      email: user.email,
      phoneNumber: user.phoneNumber,
      birthDate: user.birthDate,
      address: user.address,
      role: user.role.name,
      avatar: 1
    );
  }

  // ── Register ─────────────────────────────────────────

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
    await _wait();
    _checkPhone(phoneNumber);

    return phoneNumber;
  }

  // ── Verify registration OTP ──────────────────────────

  @override
  Future<String> verifyCode(
    String otp,
    String phoneNumber,
  ) async {
    await _wait();
    _checkOtp(otp);

    _user = _fullUser;

    return 'fake-full';
  }

  // ── Login ────────────────────────────────────────────

  @override
  Future<String> signIn(
    {String? phone, String? email, required String password}
  ) async {
    await _wait();
    _checkPhone(phone ?? '');
  
    if (password != '12345678') {
      throw AuthException(
        ErrorCode.invalidCredentials,
      );
    }

    _user = _fullUser;

    return 'fake-full';
  }

  // ── Google login ─────────────────────────────────────

  @override
  Future<GoogleAuthResult?> signInWithGoogle() async {
    try {
      if (useRealGoogle) {
        await _initGoogle();
        await GoogleSignIn.instance.authenticate();
      }
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        return null;
      }

      rethrow;
    }

    await _wait();

    if (failGoogle) {
      throw const ServerException();
    }

    final completed = await _storage.read(key: _doneKey);

    // Existing Google user.
    if (completed == 'no') {
      _user = _fullUser;

      return GoogleAuthResult.authenticated(
        user: _toUserModel(_user!),
        token: 'fake-google',
      );
    }

    // New Google user.
    _user = null;
    _googlePending = true;

    return const GoogleAuthResult.registrationRequired(
      message: 'Please complete your registration.',
    );
  }

  // ── Google registration: 1. profile ──────────────────

  @override
  Future<void> completeProfile(
    String phone,
    DateTime birthDate,
    String? address,
  ) async {
    await _wait();
    _checkPhone(phone);

    if (!_googlePending) {
      throw const UnauthorizedException(message: 'Sign in with Google first');
    }

    _pendingBirthDate = birthDate;
    _pendingAddress = address;
  }

  // ── Google registration: 2. OTP ──────────────────────

  @override
  Future<GoogleAuthResult> verifyOtpForGoogle(
    String otp,
    String phone,
  ) async {
    await _wait();
    _checkPhone(phone);
    _checkOtp(otp);

    _user = _makeUser(
      phone: phone,
      birthDate: _pendingBirthDate,
      address: _pendingAddress,
    );
    _googlePending = false;
    await _storage.write(key: _doneKey, value: 'yes');

    return GoogleAuthResult.authenticated(
      user: _toUserModel(_user!),
      token: 'fake-google',
    );
  }

  // ── Resend OTP ────────────────────────────────────────

  @override
  Future<void> resendOtp(String phone) async {
    await _wait();
    _checkPhone(phone);
  }

  @override
  Future<void> resendOtpForGoogle(String phone) => resendOtp(phone);

  // ── Current user ──────────────────────────────────────

  @override
  Future<User> getCurrentUser() async {
    await _wait();

    if (failSession) {
      throw UnauthorizedException(
        message: 'Session expired',
      );
    }

    if (_user != null) {
      return _user!;
    }

    final token = await _tokens.read();

    if (token == 'fake-google') {
      return _googleUser();
    }

    return _fullUser;
  }

  // ── Forgot password ───────────────────────────────────

  @override
  Future<void> sendResetCode(String phone) async {
    await _wait();
    _checkPhone(phone);
  }

  @override
  Future<String> verifyResetCode(
    String otp,
    String phone,
  ) async {
    await _wait();
    _checkPhone(phone);
    _checkOtp(otp);

    return 'fake-reset';
  }

  @override
  Future<void> resetPassword(
    String resetToken,
    String password,
    String phoneNumber,
  ) async {
    await _wait();

    if (password == 'Fail1234!') {
      throw const ServerException();
    }
  }

  // ── Logout ────────────────────────────────────────────

  @override
  Future<void> signOut(String token) async {
    _user = null;
    try {
      await _wait();

      if (failSignOut) {
        throw const NetworkException();
      }
    } finally {
      if (useRealGoogle) {
        await _initGoogle();
        await GoogleSignIn.instance.signOut();
      }
    }
  }
}