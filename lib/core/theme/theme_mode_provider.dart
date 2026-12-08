import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'theme_mode_provider.g.dart';

const _key = 'theme_mode';

/// The saved choice. Follows the phone if nothing usable is saved.
ThemeMode readThemeMode(SharedPreferences preferences) =>
    ThemeMode.values.asNameMap()[preferences.getString(_key)] ??
    ThemeMode.system;

/// The choice found on launch. Overridden in `main`.
@Riverpod(keepAlive: true)
ThemeMode initialThemeMode(Ref ref) => ThemeMode.system;

/// Light, dark, or whatever the phone uses.
@Riverpod(keepAlive: true)
class AppThemeMode extends _$AppThemeMode {
  @override
  ThemeMode build() => ref.watch(initialThemeModeProvider);

  Future<void> set(ThemeMode mode) async {
    state = mode;
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(_key, mode.name);
  }
}
