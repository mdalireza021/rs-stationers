/// Build-time settings, overridden with `--dart-define`.
abstract final class Env {
  static const apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://rs-stationers-api.vercel.app/api/v1',
  );

  /// Tells the server the request comes from the shopper app.
  static const userAgent = 'rsstationers.flutter/v1';

  static const connectTimeout = Duration(seconds: 15);
  static const receiveTimeout = Duration(seconds: 30);
}
