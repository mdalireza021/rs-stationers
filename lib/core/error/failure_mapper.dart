import 'package:dio/dio.dart';

import 'failures.dart';

/// Turns anything thrown by a data source into a [Failure].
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
      final status = error.response?.statusCode ?? 0;
      if (status == 401 || status == 403) return const UnauthorizedFailure();
      if (status == 404) return const NotFoundFailure();
      if (status >= 500) return const ServerFailure();
      return const UnknownFailure();
    default:
      return const UnknownFailure();
  }
}
