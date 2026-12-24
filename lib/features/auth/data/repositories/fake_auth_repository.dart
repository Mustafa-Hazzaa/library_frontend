// import '../../domain/entities/auth_session.dart';
// import '../../domain/entities/auth_types.dart';
// import '../../domain/entities/user.dart';
// import '../../domain/exceptions/auth_exception.dart';
// import '../../domain/repositories/auth_repository.dart';

// class FakeAuthRepository implements AuthRepository {
//   User? _currentUser;

//   MemberType _role = MemberType.student;

//   Future<void> _wait() =>
//       Future<void>.delayed(const Duration(milliseconds: 700));

//   User get _fakeUser => const User(
//         id: 1,
//         name: 'Test User',
//         email: 'test@gmail.com',
//         phoneNumber: '0999999999',
//         birthDate: null,
//         address: 'Damascus',
//       );

// @override
// Future<AuthSession> signIn({
//   required String phoneNumber,
//   required String password,
// }) async {
//   await _wait();

//   if (phoneNumber.isEmpty || password.length < 6) {
//     throw AuthException(AuthErrorCode.invalidCredentials);
//   }

//   _currentUser = _fakeUser;
//   _role = MemberType.student;

//   return AuthSession(
//     role: _role.name,
//     token: 'fake_token',
//     user: _currentUser!,
//   );
// }

//   @override
//   Future<User> register({
//     required String name,
//     required String email,
//     required String password,
//     required String passwordConfirmation,
//     required String phoneNumber,
//     required DateTime birthDate,
//     String? address,
//   }) async {
//     await _wait();

//     if (name.isEmpty) {
//       throw AuthException(AuthErrorCode.enterName);
//     }

//     if (!email.contains('@')) {
//       throw AuthException(AuthErrorCode.invalidEmail);
//     }

//     if (password.length < 8) {
//       throw AuthException(AuthErrorCode.weakPassword);
//     }

//     if (password != passwordConfirmation) {
//       throw AuthException(AuthErrorCode.passwordMismatch);
//     }

//     _role = MemberType.student;

//     _currentUser = User(
//       id: 1,
//       name: name,
//       email: email,
//       phoneNumber: phoneNumber,
//       birthDate: birthDate,
//       address: address,
//     );

//     return _currentUser!;
//   }

//   @override
//   Future<void> sendResetLink(String email) async {
//     await _wait();

//     if (!email.contains('@')) {
//       throw AuthException(AuthErrorCode.invalidEmail);
//     }
//   }

//   @override
//   Future<String> verifyCode(
//     String otp,
//     String phoneNumber,
//   ) async {
//     await _wait();

//     if (otp.length != 6) {
//       throw AuthException(AuthErrorCode.enterAllDigits);
//     }

//     return 'fake_token';
//   }

//   @override
//   Future<void> setNewPassword(String password) async {
//     await _wait();

//     if (password.length < 8) {
//       throw AuthException(AuthErrorCode.weakPassword);
//     }
//   }

//   @override
//   Future<AuthSession> signInWithProvider(
//     SocialProvider provider,
//   ) async {
//     await _wait();

//     _currentUser = _fakeUser;
//     _role = MemberType.student;

//     return AuthSession(
//       role: _role.name,
//       token: 'fake_social_token',
//       user: _currentUser!,
//     );
//   }

//   @override
//   Future<AuthSession> getCurrentSession() async {
//     await _wait();

//     return AuthSession(
//       role: _role.name,
//       user: _currentUser ?? _fakeUser,
//     );
//   }
  
// }