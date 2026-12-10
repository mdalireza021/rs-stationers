/// Errors the app understands. Pure Dart, so the domain layer may use them.
///
/// Logic branches on the type (from the status code), never on the text.
sealed class Failure implements Exception {
  const Failure(this.message, {this.errors = const [], this.code, this.data});

  /// Safe to show to the user.
  final String message;

  /// The server's `ErrorList`, one entry per problem.
  final List<String> errors;

  /// The server's `ErrorCode`, which only some errors have.
  final String? code;

  /// The envelope's `Data`: a new checkout summary when an order was refused.
  final Object? data;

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
    String? code,
    Object? data,
  ]) : super(errors: errors, code: code, data: data);
}

final class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure([super.message = 'Please sign in again.']);
}

final class ForbiddenFailure extends Failure {
  const ForbiddenFailure([
    super.message = 'This account is not allowed.',
    String? code,
  ]) : super(code: code);
}

final class NotFoundFailure extends Failure {
  const NotFoundFailure([
    super.message = 'This is no longer available.',
    String? code,
  ]) : super(code: code);
}

/// 409: the state changed. [data] holds the new checkout summary when the
/// total or the delivery changed.
final class ConflictFailure extends Failure {
  const ConflictFailure([
    super.message = 'Something changed. Please review and try again.',
    List<String> errors = const [],
    Object? data,
    String? code,
  ]) : super(errors: errors, code: code, data: data);
}

/// 422 with a code: the store cannot deliver to the chosen address.
final class DeliveryFailure extends Failure {
  const DeliveryFailure([
    super.message = 'Delivery is not available for this address.',
    String? code,
  ]) : super(code: code);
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
