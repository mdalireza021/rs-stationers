import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Where the customer token lives between launches.
abstract interface class TokenStore {
  Future<String?> read();

  Future<void> write(String token);

  Future<void> delete();
}

/// Keychain on iOS, Keystore-backed storage on Android.
class SecureTokenStore implements TokenStore {
  const SecureTokenStore([this._storage = const FlutterSecureStorage()]);

  static const _key = 'customer_token';

  final FlutterSecureStorage _storage;

  @override
  Future<String?> read() async {
    try {
      return await _storage.read(key: _key);
    } catch (_) {
      // Unreadable storage (for example after a device restore): start as guest.
      return null;
    }
  }

  @override
  Future<void> write(String token) => _storage.write(key: _key, value: token);

  @override
  Future<void> delete() => _storage.delete(key: _key);
}
