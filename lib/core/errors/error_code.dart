/// Every error the app knows.
enum ErrorCode {
  network, server, unauthorized, notFound, tooManyRequests, unknown,
  invalidCredentials, enterName, invalidEmail, weakPassword, enterAllDigits,
  passwordMismatch, missingPhoneNumber, invalidPhoneNumber, invalidBirthDate,
  wrongCode, codeExpired, phoneRejected, emailRejected, invalidData, accountNotFound,
  alreadyReviewed,
}
