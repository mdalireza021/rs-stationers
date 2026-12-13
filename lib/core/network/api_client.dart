import 'dart:convert';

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

  Future<ApiResponse> delete(String path, {Json? query}) =>
      _send('DELETE', path, query: query);

  /// Sends [file] as the multipart field `file`.
  Future<ApiResponse> postFile(
    String path, {
    required List<int> bytes,
    required String filename,
    required String contentType,
  }) => _send(
    'POST',
    path,
    rawData: FormData.fromMap({
      'file': MultipartFile.fromBytes(
        bytes,
        filename: filename,
        contentType: DioMediaType.parse(contentType),
      ),
    }),
  );

  /// For a file, which comes without the envelope.
  Future<List<int>> getBytes(String path) async {
    try {
      final response = await _dio.get<List<int>>(
        path,
        options: Options(responseType: ResponseType.bytes),
      );
      return response.data ?? const [];
    } catch (error, stackTrace) {
      if (error is DioException) _decodeError(error.response);
      Error.throwWithStackTrace(mapToFailure(error), stackTrace);
    }
  }

  /// An error asked for as bytes still holds the JSON envelope.
  static void _decodeError(Response<dynamic>? response) {
    final body = response?.data;
    if (body is! List<int>) return;
    try {
      response!.data = jsonDecode(utf8.decode(body));
    } on FormatException {
      // Not JSON, for example a proxy's error page: the status still counts.
    }
  }

  Future<ApiResponse> _send(
    String method,
    String path, {
    Json? query,
    Json? data,
    Object? rawData,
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
        data: rawData ?? (data == null ? null : {'Data': data}),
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
