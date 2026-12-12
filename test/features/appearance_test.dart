import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rs_stationers/core/theme/theme_mode_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/pump_app.dart';

Brightness brightness(WidgetTester tester) =>
    Theme.of(tester.element(find.byType(Scaffold).first)).brightness;

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('a guest can switch to dark and the choice is saved', (
    tester,
  ) async {
    await pumpApp(tester, storeApi());
    await tester.tap(find.byIcon(Icons.person_outline));
    await tester.pumpAndSettle();
    expect(brightness(tester), Brightness.light);

    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();

    expect(brightness(tester), Brightness.dark);
    final preferences = await SharedPreferences.getInstance();
    expect(readThemeMode(preferences), ThemeMode.dark);
  });

  testWidgets('the saved choice is applied on launch', (tester) async {
    SharedPreferences.setMockInitialValues({'theme_mode': 'dark'});
    final preferences = await SharedPreferences.getInstance();

    await pumpApp(
      tester,
      storeApi(),
      overrides: [
        initialThemeModeProvider.overrideWithValue(readThemeMode(preferences)),
      ],
    );

    expect(brightness(tester), Brightness.dark);
  });

  test('an unknown saved value follows the phone', () async {
    SharedPreferences.setMockInitialValues({'theme_mode': 'sepia'});

    final preferences = await SharedPreferences.getInstance();

    expect(readThemeMode(preferences), ThemeMode.system);
  });
}
