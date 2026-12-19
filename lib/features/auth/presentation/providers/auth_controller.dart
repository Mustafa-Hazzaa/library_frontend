import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/errors/exceptions/app_exception.dart';
import '../../data/repositories/auth_repository_provider.dart';
import '../../domain/entities/auth_session.dart';
import '../../domain/entities/auth_types.dart';
import '../../domain/exceptions/auth_exception.dart';
import '../../domain/repositories/auth_repository.dart';
import 'auth_result.dart';

part 'auth_controller.g.dart';

/// Runs the requests of the auth book. State = "is a request running?".
/// It does NOT open the session: the book animation does that (see
/// BookEnterOverlay) by calling AuthNotifier.startSession.
@riverpod
class AuthController extends _$AuthController {
  @override
  bool build() => false;

  Future<AuthResult> _run(
    Future<AuthSession?> Function(AuthRepository repository) job,
  ) async {
    state = true;
    try {
      final session = await job(ref.read(authRepositoryProvider));
      return AuthResult(session: session);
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

  Future<AuthResult> signIn({required String id, required String password}) =>
      _run((r) => r.signIn(id: id, password: password));

  Future<AuthResult> signInWithProvider(SocialProvider provider) =>
      _run((r) => r.signInWithProvider(provider));

  Future<AuthError?> register({
    required String name,
    required String email,
    required String password,
    required MemberType type,
  }) async {
    final result = await _run((r) async {
      await r.register(
          name: name, email: email, password: password, type: type);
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

  Future<AuthError?> verifyCode(String code) async {
    final result = await _run((r) async {
      await r.verifyCode(code);
      return null;
    });
    return result.error;
  }

  Future<AuthError?> setNewPassword(String password) async {
    final result = await _run((r) async {
      await r.setNewPassword(password);
      return null;
    });
    return result.error;
  }
}
