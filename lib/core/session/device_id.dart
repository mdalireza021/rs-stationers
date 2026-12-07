import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import 'token_store.dart';

const _key = 'device_id';

/// Made once on first launch and kept for the life of the install. A guest's
/// cart and wishlist belong to it.
Future<String> loadDeviceId(SharedPreferences preferences) async {
  final saved = preferences.getString(_key);
  if (saved != null && saved.isNotEmpty) return saved;
  final id = const Uuid().v4();
  await preferences.setString(_key, id);
  return id;
}

/// What the app starts with.
///
/// iOS keeps the Keychain when the app is deleted, but not preferences. So with
/// no saved device id this is a new install and any token is left over.
Future<({String deviceId, String? token})> restoreSession(
  SharedPreferences preferences,
  TokenStore tokens,
) async {
  final newInstall = (preferences.getString(_key) ?? '').isEmpty;
  if (newInstall) {
    try {
      await tokens.delete();
    } catch (_) {
      // Unreadable storage must not stop the app from starting.
    }
  }
  return (
    deviceId: await loadDeviceId(preferences),
    token: newInstall ? null : await tokens.read(),
  );
}
