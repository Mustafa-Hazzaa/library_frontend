import 'package:library_frontend/features/auth/domain/entities/auth_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/errors/exceptions/app_exception.dart';
import '../../data/repositories/auth_repository_provider.dart';
import '../../domain/entities/auth_types.dart';
import '../../domain/exceptions/auth_exception.dart';
import '../../domain/repositories/auth_repository.dart';
import 'auth_result.dart';

part 'auth_controller.g.dart';

@Riverpod(keepAlive: true)
class AuthController extends _$AuthController {
  @override
  bool build() => false;

  Future<AuthResult> _run(
    Future<AuthState?> Function(AuthRepository repository) job,
  ) async {
    state = true;
    try {
      await job(ref.read(authRepositoryProvider));
      return AuthResult();
    } on AuthException catch (e) {
      return AuthResult(error: AuthError.code(e.code));
    } on AppException catch (e) {
      return AuthResult(error: AuthError.message(e.message));
    } catch (_) {
      return const AuthResult(error: AuthError.message(null));
    } finally {
      state = false;
    }
  }

  Future<AuthResult> signIn({
    required String phoneNumber,
    required String password,
  }) {
    // TODO: implement getCurrentSession
    throw UnimplementedError();

    // {
    //   return _run((repository) async {
    //     final session = await repository.signIn(
    //       phoneNumber: phoneNumber,
    //       password: password,
    //     );

    //     ref.read(currentUserProvider.notifier).setUser(
    //       session.user,
    //     );

    //     ref.read(authProvider.notifier).startSession(
    //       session,
    //     );

    //     return session;
    //   });
  }

  Future<AuthResult> signInWithProvider(SocialProvider provider) =>
      _run((r) => r.signInWithProvider(provider));

  Future<AuthError?> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
    required String phoneNumber,
    required DateTime birthDate,
    String? address,
  }) async {
    final result = await _run((r) async {
      final user = await r.register(
        name: name,
        email: email,
        password: password,
        passwordConfirmation: passwordConfirmation,
        phoneNumber: phoneNumber,
        birthDate: birthDate,
        address: address,
      );

      return null;
    });

    return result.error;
  }

  Future<AuthError?> sendResetLink(String email) async {
    final result = await _run((r) async {
      await r.sendResetLink(email);
      return null;
    });
    return result.error;
  }

  Future<AuthError?> verifyCode(String otp, String phoneNumber) async {
    // try {
    //   state = true;

    //   final token = await ref
    //       .read(authRepositoryProvider)
    //       .verifyCode(otp, phoneNumber);

    //   final storage = ref.read(tokenStorageProvider);

    //   await storage.save(token);

    //   final session = await ref
    //       .read(authRepositoryProvider)
    //       .getCurrentSession();

    //   await storage.saveRole(session.role);

    //   ref.read(currentUserProvider.notifier).setUser(session.user);

    //   ref
    //       .read(authProvider.notifier)
    //       .startSession(
    //         AuthSession(user: session.user, role: session.role, token: token),
    //       );

    //   return null;
    // } catch (e) {
    //   // Keep your existing error handling here.
    //   rethrow;
    // } finally {
    //   state = false;
    // }
    // TODO: implement getCurrentSession
    throw UnimplementedError();
  }

  Future<AuthError?> setNewPassword(String password) async {
    final result = await _run((r) async {
      await r.setNewPassword(password);
      return null;
    });
    return result.error;
  }
}
