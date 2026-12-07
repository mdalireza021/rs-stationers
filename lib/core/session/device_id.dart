import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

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
