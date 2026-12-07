import 'package:dio/dio.dart';

import '../error/failure_mapper.dart';
import '../error/failures.dart';
import 'api_interceptor.dart';

typedef Json = Map<String, dynamic>;

/// The `{ Data, Message, ErrorList }` envelope of a successful response.
class ApiResponse {
  const ApiResponse(this.data, this.message);

  final Object? data;
  final String message;

  Json get object => _expect<Json>(data);

  List<Json> get list => _expect<List<dynamic>>(data).cast<Json>();

  static T _expect<T>(Object? value) {
    if (value is T) return value;
    throw const UnknownFailure('The server sent an unexpected answer.');
  }
}

/// The one way to reach the API: wraps request bodies, unwraps responses and
/// throws a [Failure] for everything that goes wrong.
class ApiClient {
  const ApiClient(this._dio);

  final Dio _dio;

  Future<ApiResponse> get(String path, {Json? query, bool anonymous = false}) =>
      _send('GET', path, query: query, anonymous: anonymous);

  Future<ApiResponse> post(
    String path, {
    Json? data,
    Map<String, String>? headers,
    bool anonymous = false,
  }) => _send('POST', path, data: data, headers: headers, anonymous: anonymous);

  Future<ApiResponse> put(String path, {required Json data}) =>
      _send('PUT', path, data: data);

  Future<ApiResponse> delete(String path) => _send('DELETE', path);

  Future<ApiResponse> _send(
    String method,
    String path, {
    Json? query,
    Json? data,
    Map<String, String>? headers,
    bool anonymous = false,
  }) async {
    try {
      final response = await _dio.request<dynamic>(
        path,
        // Unknown or null parameters are rejected by the server.
        queryParameters: query == null
            ? null
            : ({...query}..removeWhere((_, value) => value == null)),
        data: data == null ? null : {'Data': data},
        options: Options(
          method: method,
          headers: headers,
          extra: {ApiInterceptor.anonymous: anonymous},
        ),
      );
      final body = response.data;
      if (body is! Map) {
        throw const UnknownFailure('The server sent an unexpected answer.');
      }
      return ApiResponse(body['Data'], body['Message'] as String? ?? '');
    } catch (error, stackTrace) {
      Error.throwWithStackTrace(mapToFailure(error), stackTrace);
    }
  }
}
