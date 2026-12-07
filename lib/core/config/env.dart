/// Build-time settings, overridden with `--dart-define`.
abstract final class Env {
  static const apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://api.example.com',
  );

  /// Use in-memory sample data until the backend exists.
  static const useMock = bool.fromEnvironment('USE_MOCK', defaultValue: true);

  static const connectTimeout = Duration(seconds: 15);
  static const receiveTimeout = Duration(seconds: 20);
}
