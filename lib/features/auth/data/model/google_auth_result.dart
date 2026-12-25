import 'package:freezed_annotation/freezed_annotation.dart';

import 'user_model.dart';

part 'google_auth_result.freezed.dart';

@freezed
sealed class GoogleAuthResult with _$GoogleAuthResult {
  const factory GoogleAuthResult.authenticated({
    required UserModel user,
    required String token,
  }) = GoogleAuthenticated;

  const factory GoogleAuthResult.registrationRequired({
    required String message,
  }) = GoogleRegistrationRequired;
}