import 'package:dio/dio.dart';

import 'failures.dart';

/// Turns anything thrown by the network layer into a [Failure].
Failure mapToFailure(Object error) {
  if (error is Failure) return error;
  if (error is! DioException) return const UnknownFailure();

  switch (error.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.connectionError:
      return const NetworkFailure();
    case DioExceptionType.badResponse:
      return _fromResponse(error.response);
    default:
      return const UnknownFailure();
  }
}

Failure _fromResponse(Response<dynamic>? response) {
  final status = response?.statusCode ?? 0;
  final body = response?.data;
  final envelope = body is Map ? body : const <String, dynamic>{};

  final list = envelope['ErrorList'];
  final errors = [
    if (list is List)
      for (final item in list)
        if (item is String && item.trim().isNotEmpty) item,
  ];
  final message = envelope['Message'];
  final text = errors.isNotEmpty
      ? errors.join('\n')
      : (message is String && message.trim().isNotEmpty ? message : null);

  final code = envelope['ErrorCode'] as String?;
  final data = envelope['Data'];

  final seconds = int.tryParse(response?.headers.value('retry-after') ?? '');
  final retryAfter = seconds == null ? null : Duration(seconds: seconds);
  final wait = seconds == null ? '' : ' Try again in ${_wait(seconds)}.';

  return switch (status) {
    400 => ValidationFailure(
      text ?? const ValidationFailure().message,
      errors,
      code,
      data,
    ),
    401 => UnauthorizedFailure(text ?? const UnauthorizedFailure().message),
    403 => ForbiddenFailure(text ?? const ForbiddenFailure().message, code),
    404 => NotFoundFailure(text ?? const NotFoundFailure().message, code),
    409 => ConflictFailure(
      text ?? const ConflictFailure().message,
      errors,
      data,
      code,
    ),
    422 when code == null => const IdempotencyFailure(),
    // `Message` is written for the customer here, unlike `ErrorList`.
    422 => DeliveryFailure(
      message is String && message.isNotEmpty
          ? message
          : const DeliveryFailure().message,
      code,
    ),
    429 => RateLimitFailure('Too many attempts.$wait', retryAfter),
    503 => UnavailableFailure('The store is busy right now.$wait', retryAfter),
    >= 500 => const ServerFailure(),
    _ => const UnknownFailure(),
  };
}

String _wait(int seconds) =>
    seconds < 60 ? '$seconds seconds' : '${(seconds / 60).ceil()} minutes';
