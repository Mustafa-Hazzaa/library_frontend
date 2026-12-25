import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../../../core/constants/enums.dart';
import '../../../../core/errors/exceptions/app_exception.dart';
import '../../../../core/storage/token_storage.dart';
import '../../domain/entities/user.dart';
import '../../domain/exceptions/auth_exception.dart';
import '../../domain/repositories/auth_repository.dart';

class FakeAuthRepository implements AuthRepository {
  FakeAuthRepository(this._tokens);

  // ---- test switches: change, then hot restart ----
  static const useRealGoogle = true;  // false = no Google setup needed
  static const failGoogle = false;    // Google login fails
  static const failSession = false;   // fetching the user says "expired"
  static const failSignOut = false;   // logout request fails

  static const _storage = FlutterSecureStorage();
  static const _doneKey = 'fake_google_done';

  final TokenStorage _tokens;
  User? _user;
  Future<void>? _googleInit;

  Future<void> _initGoogle() => _googleInit ??=
      GoogleSignIn.instance.initialize(serverClientId: 'YOUR_WEB_CLIENT_ID');

  Future<void> _wait() => Future.delayed(const Duration(milliseconds: 700));

  /// Special phone numbers that trigger errors.
  void _checkPhone(String phone) {
    if (phone == '0900000000') throw const NetworkException();
    if (phone == '0900000001') throw const ServerException();
    if (phone == '0900000002') {
      throw ValidationException(message: 'Phone already used', fieldErrors: {});
    }
  }

  void _checkOtp(String otp) {
    if (otp.startsWith('9')) throw const ServerException();
    if (!otp.startsWith('1')) {
      throw ValidationException(message: 'Wrong code', fieldErrors: {});
    }
  }

  User _makeUser({String? phone, DateTime? birthDate, String? address}) => User(
        id: 1,
        name: 'Test User',
        email: 'test@gmail.com',
        phoneNumber: phone,
        birthDate: birthDate,
        address: address,
        role: MemberType.user,
      );

  User get _fullUser =>
      _makeUser(phone: '0999999999', birthDate: DateTime(2004));

  Future<User> _googleUser() async =>
      await _storage.read(key: _doneKey) == 'yes' ? _fullUser : _makeUser();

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

  @override
  Future<String> verifyCode(String otp, String phoneNumber) async {
    await _wait();
    _checkOtp(otp);
    _user = _fullUser;
    return 'fake-full';
  }

  @override
  Future<String> signIn(String phone, String password) async {
    await _wait();
    _checkPhone(phone);
    if (password != '12345678') {
      throw AuthException(AuthErrorCode.invalidCredentials);
    }
    _user = _fullUser;
    return 'fake-full';
  }

  @override
  Future<String?> signInWithGoogle() async {
    try {
      if (useRealGoogle) {
        await _initGoogle();
        await GoogleSignIn.instance.authenticate();
      }
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) return null;
      rethrow;
    }
    await _wait();
    if (failGoogle) throw const ServerException();
    _user = await _googleUser();
    return 'fake-google';
  }

  @override
  Future<User> getCurrentUser() async {
    await _wait();
    if (failSession) {
      throw UnauthorizedException(message: 'Session expired');
    }
    if (_user != null) return _user!;
    final token = await _tokens.read();
    return token == 'fake-google' ? _googleUser() : _fullUser;
  }

  @override
  Future<void> completeProfile(
    String phone,
    DateTime birthDate,
    String? address,
  ) async {
    await _wait();
    _checkPhone(phone);
    _user = _makeUser(phone: phone, birthDate: birthDate, address: address);
    await _storage.write(key: _doneKey, value: 'yes');
  }

  @override
  Future<void> sendResetCode(String phone) async {
    await _wait();
    _checkPhone(phone);
  }

  @override
  Future<String> verifyResetCode(String otp, String phone) async {
    await _wait();
    _checkOtp(otp);
    return 'fake-reset';
  }

  @override
  Future<void> resetPassword(String resetToken, String password) async {
    await _wait();
    if (password == 'Fail1234!') throw const ServerException();
  }

  @override
  Future<void> signOut() async {
    try {
      await _wait();
      if (failSignOut) throw const NetworkException();
    } finally {
      _user = null;
      if (useRealGoogle) {
        await _initGoogle();
        await GoogleSignIn.instance.signOut();
      }
    }
  }
}