/// Errors the app understands. Pure Dart, so the domain layer may use them.
///
/// Logic branches on the type (from the status code), never on the text.
sealed class Failure implements Exception {
  const Failure(this.message, {this.errors = const []});

  /// Safe to show to the user.
  final String message;

  /// The server's `ErrorList`, one entry per problem.
  final List<String> errors;

  @override
  String toString() => '$runtimeType: $message';
}

final class NetworkFailure extends Failure {
  const NetworkFailure([
    super.message = 'Check your internet connection and try again.',
  ]);
}

/// 400: bad input, or the cart or form cannot be accepted as it is.
final class ValidationFailure extends Failure {
  const ValidationFailure([
    super.message = 'Please check the details and try again.',
    List<String> errors = const [],
  ]) : super(errors: errors);
}

final class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure([super.message = 'Please sign in again.']);
}

final class ForbiddenFailure extends Failure {
  const ForbiddenFailure([super.message = 'This account is not allowed.']);
}

final class NotFoundFailure extends Failure {
  const NotFoundFailure([super.message = 'This is no longer available.']);
}

/// 409: the state changed. [data] holds the new checkout summary when the
/// total changed.
final class ConflictFailure extends Failure {
  const ConflictFailure([
    super.message = 'Something changed. Please review and try again.',
    List<String> errors = const [],
    this.data,
  ]) : super(errors: errors);

  final Object? data;
}

/// 422: the idempotency key was already used with a different body.
final class IdempotencyFailure extends Failure {
  const IdempotencyFailure([super.message = 'Please place the order again.']);
}

final class RateLimitFailure extends Failure {
  const RateLimitFailure([
    super.message = 'Too many attempts. Please wait a moment.',
    this.retryAfter,
  ]);

  final Duration? retryAfter;
}

final class UnavailableFailure extends Failure {
  const UnavailableFailure([
    super.message = 'The store is busy right now. Please try again shortly.',
    this.retryAfter,
  ]);

  final Duration? retryAfter;
}

final class ServerFailure extends Failure {
  const ServerFailure([super.message = 'The server had a problem. Try again.']);
}

final class UnknownFailure extends Failure {
  const UnknownFailure([super.message = 'Something went wrong.']);
}
