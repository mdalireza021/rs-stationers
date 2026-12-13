import 'package:dio/dio.dart';

import 'endpoints.dart';

/// Adds the store's headers and reports a rejected token.
class ApiInterceptor extends Interceptor {
  ApiInterceptor({
    required this.deviceId,
    required this.userAgent,
    required this.readToken,
    required this.onTokenRejected,
    this.readLanguage = _noLanguage,
  });

  static String? _noLanguage() => null;

  /// Set in `Options.extra` for endpoints that never take a token.
  static const anonymous = 'anonymous';

  final String deviceId;
  final String userAgent;
  final String? Function() readToken;
  final Future<void> Function() onTokenRejected;

  /// The customer's language code, or null to get the store default.
  final String? Function() readLanguage;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers['deviceId'] = deviceId;
    options.headers['User-Agent'] = userAgent;
    final language = readLanguage();
    if (language != null) options.headers['Accept-Language'] = language;
    final token = readToken();
    if (token != null && options.extra[anonymous] != true) {
      options.headers['Token'] = token;
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final sent = err.requestOptions.headers['Token'];
    // A late answer to a request made with an old token (for example just after
    // a password change) must not sign out the new session.
    // Signing out clears the token itself, so a refused sign out is no expiry.
    if (err.response?.statusCode == 401 &&
        err.requestOptions.path != Endpoints.logout &&
        sent != null &&
        sent == readToken()) {
      await onTokenRejected();
    }
    handler.next(err);
  }
}
