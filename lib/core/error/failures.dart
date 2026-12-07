/// Errors the app understands. Pure Dart, so the domain layer may use them.
sealed class Failure implements Exception {
  const Failure(this.message);

  /// Safe to show to the user.
  final String message;

  @override
  String toString() => '$runtimeType: $message';
}

final class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'Check your internet connection.']);
}

final class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure([super.message = 'Please sign in again.']);
}

final class NotFoundFailure extends Failure {
  const NotFoundFailure([super.message = 'We could not find that.']);
}

final class ServerFailure extends Failure {
  const ServerFailure([super.message = 'The server had a problem. Try again.']);
}

final class UnknownFailure extends Failure {
  const UnknownFailure([super.message = 'Something went wrong.']);
}
