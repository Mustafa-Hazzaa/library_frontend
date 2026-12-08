import 'app_failure.dart';

class NetworkFailure extends AppFailure {
  const NetworkFailure({
    super.message = 'Please check your internet connection.',
  });
}

class ServerFailure extends AppFailure {
  const ServerFailure({
    super.message = 'Something went wrong on the server.',
  });
}

class UnauthorizedFailure extends AppFailure {
  const UnauthorizedFailure({
    super.message = 'Your session has expired. Please log in again.',
  });
}

class NotFoundFailure extends AppFailure {
  const NotFoundFailure({
    super.message = 'The requested item was not found.',
  });
}

class UnknownFailure extends AppFailure {
  const UnknownFailure({
    super.message = 'Something unexpected happened.',
  });
}